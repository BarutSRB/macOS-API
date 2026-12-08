import gzip
import hashlib
import json
import os
import re
import sqlite3
import stat
from collections import Counter
from pathlib import Path

from archive_store import SF_DATALESS, _hash_file


TEXT_SUFFIXES = {'.md', '.txt', '.json', '.jsonl', '.c', '.cc', '.cpp', '.m', '.mm', '.h', '.hpp', '.swift', '.swiftinterface', '.py', '.sh', '.s', '.diff', '.log', '.csv', '.tsv', '.toml', '.yaml', '.yml', '.tbd', '.map', '.list', '.sha256sums'}
CATEGORIES = {'restricted', 'private', 'public', 'unknown'}
VISIBILITIES = {'private', 'public', 'unknown'}
SIP_REQUIREMENTS = {'required', 'not_required', 'unknown'}
STATUSES = {'source_claim', 'probe_observation', 'static_analysis', 'proposal', 'correction'}
CHUNK_CHARS = 131072


def _json(value):
    return json.dumps(value, ensure_ascii=True, separators=(',', ':'))


def _inputs(root):
    root = Path(root)
    for base in ('research', 'legacy', 'knowledge/curated'):
        folder = root / base
        if not folder.exists():
            continue
        for directory, folders, files in os.walk(folder, followlinks=False):
            folders[:] = sorted(name for name in folders if not (Path(directory) / name).is_symlink())
            for name in sorted(files):
                path = Path(directory) / name
                info = path.lstat()
                if stat.S_ISREG(info.st_mode):
                    yield path, info


def knowledge_stamp(root):
    root = Path(root)
    digest = hashlib.sha256()
    for path, info in _inputs(root):
        relative = path.relative_to(root).as_posix()
        value = [relative, info.st_size, info.st_mtime_ns, stat.S_IMODE(info.st_mode), getattr(info, 'st_flags', 0) & SF_DATALESS]
        if relative.startswith('knowledge/curated/') and not getattr(info, 'st_flags', 0) & SF_DATALESS:
            value.append(hashlib.sha256(path.read_bytes()).hexdigest())
        digest.update(_json(value).encode('ascii'))
    withheld = root / 'knowledge/withheld-public.json'
    if withheld.is_file():
        digest.update(_json(['knowledge/withheld-public.json', hashlib.sha256(withheld.read_bytes()).hexdigest()]).encode('ascii'))
    return digest.hexdigest()


def _fingerprint(rows):
    digest = hashlib.sha256()
    for relative, metadata in rows:
        digest.update(_json([relative, metadata]).encode('ascii'))
    return digest.hexdigest()


def knowledge_fingerprint(root):
    root = Path(root)
    return _fingerprint((path.relative_to(root).as_posix(), _hash_file(path, info)) for path, info in _inputs(root))


def _framework_key(value):
    matches = re.findall(r'(?:^|/)([^/]+)\.framework(?=/|$)', value)
    return (matches[-1] if matches else value.removesuffix('.framework')).casefold()


def _api_key(name, kind):
    match = re.fullmatch(r'(\S+) method ([+-])(.+)', name)
    if match:
        cls, sign, selector = match.groups()
        return '{}[{} {}]'.format(sign, cls, selector)
    match = re.fullmatch(r'(\S+) class', name)
    if match:
        return match.group(1)
    match = re.fullmatch(r'(\S+) (property|class-property) (\S+)', name)
    if match:
        cls, member, property_name = match.groups()
        return ('+' if member == 'class-property' else '') + cls + '.' + property_name
    if kind == 'export' and name.startswith('_'):
        symbol = name[1:]
        match = re.fullmatch(r'OBJC_(?:META)?CLASS_\$_(.+)', symbol)
        return match.group(1) if match else symbol
    return name


def _classification(claims, default_visibility='unknown'):
    visibility = {claim.get('visibility', 'unknown') for claim in claims} - {'unknown'}
    sip = {claim.get('sip_requirement', 'unknown') for claim in claims} - {'unknown'}
    conflict = len(visibility) > 1 or len(sip) > 1
    selected_visibility = next(iter(visibility)) if len(visibility) == 1 else default_visibility if not visibility else 'unknown'
    selected_sip = next(iter(sip)) if len(sip) == 1 else 'unknown'
    category = 'unknown' if conflict else 'restricted' if selected_sip == 'required' else selected_visibility
    return {'category': category, 'visibility': selected_visibility, 'sip_requirement': selected_sip,
            'classification_conflict': conflict, 'classification_evidence': claims}


def _default_visibility(connection, framework):
    if '/PrivateFrameworks/' in framework:
        return 'private'
    try:
        rows = connection.execute('SELECT name FROM libraries WHERE instr(lower(name), ?)', (_framework_key(framework),))
        for row in rows:
            path = json.loads(row[0])
            if _framework_key(path) == _framework_key(framework) and '/PrivateFrameworks/' in path:
                return 'private'
    except sqlite3.OperationalError:
        pass
    return 'unknown'


def classification_for(connection, framework, item, kind=None):
    default = _default_visibility(connection, framework)
    key = _api_key(item, kind)
    claims = []
    try:
        rows = connection.execute('SELECT claims_json FROM research_apis WHERE framework_key = ? AND name_key = ?', (_framework_key(framework), key))
        for row in rows:
            claims.extend(json.loads(row[0]))
    except sqlite3.OperationalError:
        pass
    return _classification(claims, default)


def classification_lookup(connection):
    claims_by_key = {}
    private_frameworks = set()
    try:
        for framework, name, encoded in connection.execute('SELECT framework_key,name_key,claims_json FROM research_apis'):
            claims_by_key.setdefault((framework, name), []).extend(json.loads(encoded))
        for row in connection.execute('SELECT name FROM libraries'):
            path = json.loads(row[0])
            if '/PrivateFrameworks/' in path:
                private_frameworks.add(_framework_key(path))
    except sqlite3.OperationalError:
        pass

    def lookup(framework, item, kind=None):
        framework_key = _framework_key(framework)
        default = 'private' if '/PrivateFrameworks/' in framework or framework_key in private_frameworks else 'unknown'
        key = _api_key(item, kind)
        claims = claims_by_key.get((framework_key, key), [])
        return _classification(claims, default)

    return lookup


def _source_context(relative, registered):
    if relative in ('research/private-apis/privateapi.md', 'research/private-apis/workingapi.md') and relative not in registered:
        return {'topic': 'Private API catalog and historical empirical verification', 'builds': ['26A428'],
                'platform_context': 'macOS 27.0, arm64e; stated 2026-09-13',
                'evidence_status': 'Historical source claims; consult corrected signatures and later build-specific probes'}
    return registered.get(relative, {'topic': 'Unclassified research source', 'builds': [],
                                     'platform_context': 'unknown', 'evidence_status': 'Imported source; no fresh verification'})


def _text_chunks(path):
    markdown = path.suffix.lower() == '.md'
    title, first, number, content, length = path.name, 1, 0, [], 0
    fence = None
    with path.open('r', encoding='utf-8', errors='surrogateescape', newline='\n') as stream:
        for line in stream:
            number += 1
            marker = re.match(r'^ {0,3}(`{3,}|~{3,})', line) if markdown else None
            heading = re.match(r'^ {0,3}(#{1,6})\s+(.+?)\s*#*\s*\r?\n?$', line) if markdown and fence is None else None
            if heading and content:
                yield title, first, number - 1, ''.join(content)
                content, length, first = [], 0, number
            if heading:
                title = heading.group(2)
            if marker:
                token = marker.group(1)
                if fence is None:
                    fence = token
                elif token[0] == fence[0] and len(token) >= len(fence):
                    fence = None
            if length and length + len(line) > CHUNK_CHARS:
                yield title, first, number - 1, ''.join(content)
                content, length, first = [], 0, number
            if len(line) > CHUNK_CHARS:
                if content:
                    yield title, first, number - 1, ''.join(content)
                    content, length = [], 0
                for position in range(0, len(line), CHUNK_CHARS):
                    yield title, number, number, line[position:position + CHUNK_CHARS]
                first = number + 1
            else:
                content.append(line)
                length += len(line)
        if content:
            yield title, first, number, ''.join(content)


def _withheld_public(root):
    path = root / 'knowledge/withheld-public.json'
    return frozenset(json.loads(path.read_text(encoding='utf-8'))) if path.is_file() else frozenset()


def _validate_evidence(root, evidence, line_counts, withheld=frozenset()):
    if not isinstance(evidence, dict) or not isinstance(evidence.get('path'), str):
        raise ValueError('Each finding evidence reference needs an archive-relative path')
    relative = Path(evidence['path'])
    if relative.is_absolute() or '..' in relative.parts:
        raise ValueError('Finding evidence path escapes archive: ' + str(relative))
    path = root / relative
    first, last = evidence.get('line_start'), evidence.get('line_end')
    if isinstance(first, bool) or isinstance(last, bool) or not isinstance(first, int) or not isinstance(last, int) or first < 1 or last < first:
        raise ValueError('Finding evidence needs a valid LF line range: ' + str(relative))
    if not path.resolve().is_relative_to(root.resolve()):
        raise ValueError('Missing or linked finding evidence: ' + str(relative))
    if str(relative) in withheld and not path.exists() and not path.is_symlink():
        return
    if path.is_symlink() or not path.is_file():
        raise ValueError('Missing or linked finding evidence: ' + str(relative))
    if str(relative) not in line_counts:
        opener = gzip.open if path.suffix == '.gz' else open
        with opener(path, 'rb') as stream:
            total, ending = 0, b''
            for chunk in iter(lambda: stream.read(1024 * 1024), b''):
                total += chunk.count(b'\n')
                ending = chunk[-1:]
        line_counts[str(relative)] = total + bool(ending and ending != b'\n')
    if last > line_counts[str(relative)]:
        raise ValueError('Finding evidence range exceeds source: ' + str(relative))


def _curated(root):
    seen, line_counts = set(), {}
    withheld = _withheld_public(root)
    for path in sorted((root / 'knowledge/curated').glob('*.json')):
        entries = json.loads(path.read_text(encoding='utf-8'))
        if not isinstance(entries, list):
            raise ValueError('Curated research must be a list: ' + str(path))
        for entry in entries:
            if not isinstance(entry, dict) or not all(isinstance(entry.get(key), str) and entry[key].strip() for key in ('id', 'title', 'summary')):
                raise ValueError('Curated findings require nonempty id, title and summary')
            if entry['id'] in seen:
                raise ValueError('Duplicate curated finding ID: ' + entry['id'])
            seen.add(entry['id'])
            if entry.get('status') not in STATUSES:
                raise ValueError('Invalid finding status: ' + entry['id'])
            if not isinstance(entry.get('apis', []), list) or not isinstance(entry.get('evidence'), list) or not entry['evidence']:
                raise ValueError('Curated findings need API list and nonempty evidence: ' + entry['id'])
            for api in entry.get('apis', []):
                if not isinstance(api, dict) or not all(isinstance(api.get(key), str) and api[key].strip() for key in ('name', 'framework', 'kind')):
                    raise ValueError('Curated APIs require name, framework and kind: ' + entry['id'])
                if api.get('visibility', 'unknown') not in VISIBILITIES or api.get('sip_requirement', 'unknown') not in SIP_REQUIREMENTS:
                    raise ValueError('Invalid API classification: ' + entry['id'])
            for field in ('signatures', 'tested_contexts', 'restrictions', 'probe_results', 'supersedes'):
                if not isinstance(entry.get(field, []), list):
                    raise ValueError('Finding {} must be a list: {}'.format(field, entry['id']))
            for evidence in entry['evidence']:
                _validate_evidence(root, evidence, line_counts, withheld)
            yield entry


def populate_knowledge(connection, root):
    root = Path(root)
    before = knowledge_stamp(root)
    registered_path = root / 'research/metadata.json'
    registered = json.loads(registered_path.read_text()) if registered_path.is_file() else {}
    connection.executescript('''
        CREATE TABLE research_sources (
            id INTEGER PRIMARY KEY, path TEXT UNIQUE NOT NULL, size INTEGER NOT NULL,
            sha256 TEXT, hash_status TEXT NOT NULL, hash_error TEXT, storage TEXT NOT NULL,
            context_json TEXT NOT NULL
        );
        CREATE TABLE research_sections (
            id INTEGER PRIMARY KEY, source_id INTEGER NOT NULL, title_json TEXT NOT NULL,
            line_start INTEGER NOT NULL, line_end INTEGER NOT NULL, text_json TEXT NOT NULL
        );
        CREATE TABLE research_findings (id TEXT PRIMARY KEY, data_json TEXT NOT NULL);
        CREATE TABLE research_apis (
            id INTEGER PRIMARY KEY, framework_key TEXT NOT NULL, name_key TEXT NOT NULL,
            kind TEXT NOT NULL, data_json TEXT NOT NULL, claims_json TEXT NOT NULL,
            category TEXT NOT NULL, UNIQUE(framework_key,name_key,kind)
        );
        CREATE TABLE finding_apis (finding_id TEXT NOT NULL, api_id INTEGER NOT NULL,
            PRIMARY KEY(finding_id,api_id));
        CREATE INDEX research_sections_source ON research_sections(source_id);
        CREATE INDEX research_apis_lookup ON research_apis(framework_key,name_key);
    ''')
    fingerprint_rows, unavailable, count = [], [], Counter()
    for path, info in _inputs(root):
        relative = path.relative_to(root).as_posix()
        hashed = _hash_file(path, info)
        fingerprint_rows.append((relative, hashed))
        if relative.startswith('knowledge/curated/'):
            if hashed['hash_status'] != 'verified':
                raise ValueError('Curated research is unreadable: ' + relative)
            continue
        textual = path.suffix.lower() in TEXT_SUFFIXES and hashed['hash_status'] == 'verified'
        storage = 'text' if textual else 'asset_metadata'
        cursor = connection.execute('INSERT INTO research_sources(path,size,sha256,hash_status,hash_error,storage,context_json) VALUES(?,?,?,?,?,?,?)',
                                    (relative, info.st_size, hashed.get('sha256'), hashed['hash_status'], hashed.get('hash_error'), storage, _json(_source_context(relative, registered))))
        count['source_count'] += 1
        count['text_source_count' if textual else 'asset_source_count'] += 1
        if hashed['hash_status'] != 'verified':
            unavailable.append({'path': relative, **hashed})
        if textual:
            digest = hashlib.sha256()
            for title, first, last, text in _text_chunks(path):
                digest.update(text.encode('utf-8', errors='surrogateescape'))
                connection.execute('INSERT INTO research_sections(source_id,title_json,line_start,line_end,text_json) VALUES(?,?,?,?,?)',
                                   (cursor.lastrowid, _json(title), first, last, _json(text)))
                count['section_count'] += 1
            if digest.hexdigest() != hashed['sha256']:
                raise RuntimeError('Research source changed while importing: ' + relative)
    api_rows = {}
    for entry in _curated(root):
        connection.execute('INSERT INTO research_findings VALUES(?,?)', (entry['id'], _json(entry)))
        count['finding_count'] += 1
        for api in entry.get('apis', []):
            key = (_framework_key(api['framework']), _api_key(api['name'], api['kind']), api['kind'])
            value = api_rows.setdefault(key, {'api': api, 'claims': [], 'findings': set()})
            value['claims'].append({'finding_id': entry['id'], 'visibility': api.get('visibility', 'unknown'),
                                    'sip_requirement': api.get('sip_requirement', 'unknown'), 'status': entry['status'],
                                    'tested_contexts': entry.get('tested_contexts', []), 'evidence': entry['evidence']})
            value['findings'].add(entry['id'])
    category_counts = Counter()
    for (framework, name, kind), value in sorted(api_rows.items()):
        classification = _classification(value['claims'])
        cursor = connection.execute('INSERT INTO research_apis(framework_key,name_key,kind,data_json,claims_json,category) VALUES(?,?,?,?,?,?)',
                                    (framework, name, kind, _json(value['api']), _json(value['claims']), classification['category']))
        category_counts[classification['category']] += 1
        for finding in sorted(value['findings']):
            connection.execute('INSERT INTO finding_apis VALUES(?,?)', (finding, cursor.lastrowid))
    count['api_count'] = len(api_rows)
    after = knowledge_stamp(root)
    if before != after:
        raise RuntimeError('Research inputs changed while importing; rebuild the inventory again')
    return {**{key: count[key] for key in ('source_count', 'text_source_count', 'asset_source_count', 'section_count', 'finding_count', 'api_count')},
            'category_counts': dict(sorted(category_counts.items())), 'fingerprint': _fingerprint(fingerprint_rows),
            'input_stamp': after, 'unavailable_sources': unavailable,
            'asset_policy': 'All regular non-symlink research and legacy files are cataloged; recognized plain-text formats are stored losslessly in ordered sections. Compressed and binary assets retain metadata and source SHA-256 without decompression.'}


def _matches(query, value):
    if isinstance(value, str):
        return query in value.casefold()
    if isinstance(value, dict):
        return any(_matches(query, nested) for nested in value.values())
    if isinstance(value, list):
        return any(_matches(query, nested) for nested in value)
    return False


def _source_excerpt(text, needle, first_line):
    for offset, line in enumerate(text.split('\n')):
        if needle in line.casefold():
            return first_line + offset, line[:2000]
    return first_line, text[:2000]


def query_knowledge(root, query, framework=None, category=None, build=None, include_sources=True, include_findings=True):
    if category is not None and category not in CATEGORIES:
        raise ValueError('Unknown API category: ' + category)
    database = Path(root) / 'current/api.sqlite'
    if not database.is_file():
        return
    connection = sqlite3.connect(database.resolve().as_uri() + '?mode=ro', uri=True)
    try:
        needle = query.casefold()
        framework_needle = framework.casefold() if framework else None
        order = {'correction': 0, 'probe_observation': 1, 'static_analysis': 2, 'source_claim': 3, 'proposal': 4}
        findings = [(identity, json.loads(encoded)) for identity, encoded in connection.execute('SELECT id,data_json FROM research_findings')] if include_findings else []
        for finding_id, finding in sorted(findings, key=lambda value: (order[value[1]['status']], value[0])):
            apis = finding.get('apis', [])
            if framework_needle and not any(framework_needle in api['framework'].casefold() for api in apis):
                continue
            if build and not any(build.casefold() in str(context.get('build', '')).casefold() for context in finding.get('tested_contexts', [])):
                continue
            classifications = {api['name']: classification_for(connection, api['framework'], api['name'], api['kind']) for api in apis}
            if category and not any(value['category'] == category for value in classifications.values()):
                continue
            if not _matches(needle, finding):
                continue
            first = finding['evidence'][0]
            categories = {value['category'] for value in classifications.values()}
            yield {'result_type': 'research_finding', 'item': finding['title'], 'title': finding['title'], 'id': finding_id,
                   'status': finding['status'], 'summary': finding['summary'],
                   'framework': ', '.join(sorted({api['framework'] for api in apis})),
                   'category': next(iter(categories)) if len(categories) == 1 else 'mixed' if categories else 'unknown',
                   'api_classifications': classifications, 'apis': apis, 'finding': finding,
                   'tested_contexts': finding.get('tested_contexts', []), 'signatures': finding.get('signatures', []),
                   'restrictions': finding.get('restrictions', []), 'probe_results': finding.get('probe_results', []),
                   'evidence': finding['evidence'], 'path': first['path'], 'line': first['line_start'], 'text': finding['summary']}
        if category or build or not include_sources:
            return
        statement = '''SELECT s.path,s.context_json,p.title_json,p.line_start,p.line_end,p.text_json
                       FROM research_sections p JOIN research_sources s ON p.source_id=s.id
                       ORDER BY CASE WHEN s.path LIKE 'research/%.md' THEN 0 WHEN s.path LIKE '%.md' THEN 1 ELSE 2 END,s.path,p.id'''
        for path, encoded_context, encoded_title, first, last, encoded_text in connection.execute(statement):
            context, title, text = json.loads(encoded_context), json.loads(encoded_title), json.loads(encoded_text)
            if framework_needle and not (framework_needle in path.casefold() or framework_needle in title.casefold() or framework_needle in text.casefold()):
                continue
            if not (needle in title.casefold() or needle in text.casefold()):
                continue
            line, excerpt = _source_excerpt(text, needle, first)
            yield {'result_type': 'research_source', 'item': title, 'title': title, 'framework': framework or '',
                   'category': 'unknown', 'path': path, 'line': line, 'line_end': last, 'text': excerpt,
                   'stated_context': context, 'tested_contexts': [], 'evidence_status': context.get('evidence_status', 'source only; not reverified')}
    except sqlite3.Error as error:
        raise RuntimeError('Cannot query consolidated research: {}'.format(error)) from error
    finally:
        connection.close()
