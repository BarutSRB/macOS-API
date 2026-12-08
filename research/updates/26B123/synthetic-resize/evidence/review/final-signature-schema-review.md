# Independent signature schema correction review

Verdict: accepted. The original text review missed the signature field mismatch. This scoped follow-up confirms exactly three `declaration` keys changed to `text`, preserving their values and all other parsed JSON content. Key ordering and the corresponding commas changed with normal JSON serialization; there are no finding, API, evidence, restriction, result or context changes.

The current CLI formatter at `tools/api-history:273–275` directly indexes `signature["text"]`, so the corrected key matches its reachable formatter path. Existing curated records (`core.json`, `public-headers.json`, `resize-capabilities-26B123.json`) and the `tests/test_knowledge.py` fixture use the same `text` schema. No CLI/tool/product code changed.

Accepted exact SHA-256:

- Current `knowledge/curated/synthetic-resize-26B123.json`: `eb5a099d8f954f25c65352288db52d977e57589a8c618021f4c283435bb31017`. This supersedes only the prior curated-file hash acceptance in `final-report-review.md`.
- Unchanged `research/updates/26B123/synthetic-resize/README.md`: `7aad93135ece32c037cab4ab09865501b3da66aaae25829594713024ee101912`. Prior report acceptance remains valid.

The earlier source/raw-result/content review remains applicable because this correction changes no substantive values. No raw measurement rerun, build, input event, accepted-file edit or database mutation was performed by this reviewer. The parent must reindex and verify the corrected signatures and prior-record preservation after this review; this note does not pre-certify that later operation.
