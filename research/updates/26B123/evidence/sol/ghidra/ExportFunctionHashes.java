// SPDX-License-Identifier: GPL-2.0-only
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.lang.Register;
import ghidra.program.model.listing.Data;
import ghidra.program.model.scalar.Scalar;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.Listing;
import ghidra.program.model.mem.Memory;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.SourceType;
import ghidra.program.model.symbol.Symbol;
import java.util.HashMap;
import java.util.Map;
import java.io.BufferedWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;

public class ExportFunctionHashes extends GhidraScript {
    private Listing listing;
    private Memory memory;
    private final Map<Address, String> keys = new HashMap<>();

    private static boolean isDefaultName(Symbol s) {
        return s == null || s.getSource() == SourceType.DEFAULT || s.getSource() == SourceType.ANALYSIS;
    }

    private void buildKeys() {
        String prev = "<start>";
        int ordinal = 0;
        Map<String, Integer> seen = new HashMap<>();
        for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
            if (f.isExternal()) {
                continue;
            }
            String key;
            if (isDefaultName(f.getSymbol())) {
                ordinal++;
                key = prev + "#anon" + ordinal;
            } else {
                prev = f.getSymbol().getName();
                ordinal = 0;
                key = prev;
            }
            int n = seen.merge(key, 1, Integer::sum);
            if (n > 1) {
                key = key + "#dup" + n;
            }
            keys.put(f.getEntryPoint(), key);
        }
    }

    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        listing = currentProgram.getListing();
        memory = currentProgram.getMemory();
        Path out = Path.of(args[0]);
        Path tokensOut = args.length > 1 ? Path.of(args[1]) : null;
        buildKeys();
        int count = 0;
        try (BufferedWriter w = Files.newBufferedWriter(out, StandardCharsets.UTF_8);
             BufferedWriter tw = tokensOut == null ? null : Files.newBufferedWriter(tokensOut, StandardCharsets.UTF_8)) {
            for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
                monitor.checkCancelled();
                if (f.isExternal()) {
                    continue;
                }
                List<String> toks = tokens(f);
                MessageDigest md = MessageDigest.getInstance("SHA-256");
                for (String t : toks) {
                    md.update(t.getBytes(StandardCharsets.UTF_8));
                    md.update((byte) 10);
                }
                String hash = HexFormat.of().formatHex(md.digest()).substring(0, 32);
                Symbol primary = f.getSymbol();
                w.write(String.format("{\"entry\":\"0x%x\",\"key\":%s,\"name\":%s,\"size\":%d,\"ninsn\":%d,\"hash\":\"%s\"}%n",
                    f.getEntryPoint().getOffset(), json(keys.get(f.getEntryPoint())), json(primary.getName()), f.getBody().getNumAddresses(), toks.size(), hash));
                if (tw != null) {
                    tw.write("## 0x" + Long.toHexString(f.getEntryPoint().getOffset()) + " " + keys.get(f.getEntryPoint()) + "\n");
                    for (String t : toks) {
                        tw.write(t);
                        tw.write("\n");
                    }
                }
                count++;
            }
        }
        println("ExportFunctionHashes wrote " + count);
    }

    private List<String> tokens(Function f) {
        List<String> out = new ArrayList<>();
        Address entry = f.getEntryPoint();
        Map<String, Long> pages = new HashMap<>();
        for (Instruction ins : listing.getInstructions(f.getBody(), true)) {
            String m = ins.getMnemonicString();
            if (m.equals("nop")) {
                continue;
            }
            if (m.equals("adrp")) {
                Object[] d = ins.getOpObjects(0);
                Object[] v = ins.getOpObjects(1);
                if (d.length == 1 && d[0] instanceof Register r && v.length == 1) {
                    long page = v[0] instanceof Scalar s ? s.getUnsignedValue() : v[0] instanceof Address a ? a.getOffset() : -1;
                    if (page >= 0) {
                        pages.put(r.getName(), page);
                    }
                }
                continue;
            }
            String pageTarget = null;
            boolean hasRef = false;
            for (Reference r : ins.getReferencesFrom()) {
                if (r.isMemoryReference() || r.isExternalReference()) {
                    hasRef = true;
                    break;
                }
            }
            if (!hasRef && (m.startsWith("add") || m.startsWith("ld") || m.startsWith("st"))) {
                int baseOp = m.startsWith("add") ? 1 : ins.getNumOperands() - 1;
                Object[] objs = ins.getOpObjects(baseOp);
                Register base = null;
                long imm = 0;
                for (Object o : objs) {
                    if (o instanceof Register r && base == null) {
                        base = r;
                    } else if (o instanceof Scalar s) {
                        imm = s.getSignedValue();
                    }
                }
                if (m.startsWith("add") && ins.getNumOperands() > 2) {
                    for (Object o : ins.getOpObjects(2)) {
                        if (o instanceof Scalar s) {
                            imm = s.getUnsignedValue();
                        }
                    }
                }
                if (base != null && pages.containsKey(base.getName())) {
                    long target = pages.get(base.getName()) + imm;
                    Address ta = toAddr(target);
                    pageTarget = memory.contains(ta) ? identity(ta, f, entry) : "EXT";
                }
            }
            Object[] dst = ins.getNumOperands() > 0 ? ins.getOpObjects(0) : new Object[0];
            if (!m.startsWith("st") && !m.startsWith("b") && !m.startsWith("c") && !m.startsWith("t") && dst.length == 1 && dst[0] instanceof Register r) {
                pages.remove(r.getName());
                if (m.startsWith("ldp") && ins.getNumOperands() > 1) {
                    for (Object o : ins.getOpObjects(1)) {
                        if (o instanceof Register r2) {
                            pages.remove(r2.getName());
                        }
                    }
                }
            }
            if (m.equals("bl") || m.equals("blr") || m.startsWith("blra")) {
                for (int k = 0; k <= 18; k++) {
                    pages.remove("x" + k);
                }
                pages.remove("x30");
            }
            if (pageTarget != null) {
                StringBuilder pb = new StringBuilder(m);
                for (int i = 0; i < ins.getNumOperands(); i++) {
                    pb.append(i == 0 ? " " : ", ").append(ins.getDefaultOperandRepresentation(i).replaceAll("#-?(0x)?[0-9a-f]+", "#"));
                }
                pb.append(" -> ").append(pageTarget);
                out.add(pb.toString());
                continue;
            }
            StringBuilder sb = new StringBuilder(m);
            Reference ref = null;
            for (Reference r : ins.getReferencesFrom()) {
                if (r.isMemoryReference() || r.isExternalReference()) {
                    ref = r;
                    break;
                }
            }
            for (int i = 0; i < ins.getNumOperands(); i++) {
                String rep = ins.getDefaultOperandRepresentation(i);
                if (ref != null) {
                    if (rep.startsWith("#") || rep.startsWith("0x") || rep.matches(".*[0-9a-f]{8,}.*")) {
                        continue;
                    }
                    rep = rep.replaceAll("#-?(0x)?[0-9a-f]+", "#");
                } else if (rep.matches("0x1[0-9a-f]{8}") || rep.matches(".*_[0-9a-f]{8,}.*")) {
                    rep = "UNRESOLVED";
                }
                sb.append(i == 0 ? " " : ", ").append(rep);
            }
            if (ref != null) {
                sb.append(" -> ").append(identity(ref.getToAddress(), f, entry));
            }
            out.add(sb.toString());
        }
        return out;
    }

    private String identity(Address t, Function self, Address entry) {
        if (t.isExternalAddress() || !memory.contains(t)) {
            return "EXT";
        }
        Function g = getFunctionContaining(t);
        if (g != null) {
            long off = t.subtract(g.getEntryPoint());
            if (g.equals(self)) {
                return "SELF+" + off;
            }
            return "F:" + keys.getOrDefault(g.getEntryPoint(), "?") + "+" + off;
        }
        MemoryBlock b = memory.getBlock(t);
        String block = b == null ? "?" : b.getName();
        if (block.contains("cfstring")) {
            try {
                long p = memory.getLong(t.add(0x10)) & 0xFFFFFFFFFL;
                Address sa = toAddr(p);
                Data sd = listing.getDataContaining(sa);
                if (sd != null && sd.hasStringValue()) {
                    return "CFS:" + String.valueOf(sd.getValue());
                }
                byte[] buf = new byte[64];
                memory.getBytes(sa, buf);
                int n = 0;
                while (n < buf.length && buf[n] != 0) {
                    n++;
                }
                return "CFS:" + new String(buf, 0, n, StandardCharsets.UTF_8);
            } catch (Exception e) {
                return "CFS:?";
            }
        }
        Data d = listing.getDataContaining(t);
        if (d != null && d.hasStringValue() && d.getMinAddress().equals(t)) {
            Object v = d.getValue();
            return "S:" + String.valueOf(v).replaceAll("/AppleInternal/Library/BuildRoots/[^/]+/Library/Caches/com\\.apple\\.xbs/[^/]+/", "<buildroot>/");
        }
        Symbol s = getSymbolAt(t);
        if (!isDefaultName(s)) {
            return "D:" + block + ":" + s.getName();
        }
        Symbol before = currentProgram.getSymbolTable().getPrimarySymbol(t);
        if (block.contains("__TEXT") || block.contains("literal")) {
            byte[] bytes = new byte[16];
            try {
                memory.getBytes(t, bytes);
                return "C:" + block + ":" + HexFormat.of().formatHex(bytes);
            } catch (Exception e) {
                return "D:" + block + ":?";
            }
        }
        return "D:" + block + ":?";
    }

    private static String json(String s) {
        StringBuilder sb = new StringBuilder("\"");
        for (char c : s.toCharArray()) {
            if (c == '"' || c == '\\') {
                sb.append('\\').append(c);
            } else if (c < 0x20) {
                sb.append(String.format("\\u%04x", (int) c));
            } else {
                sb.append(c);
            }
        }
        return sb.append('"').toString();
    }
}
