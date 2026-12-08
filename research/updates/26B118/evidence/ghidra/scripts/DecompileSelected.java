// SPDX-License-Identifier: GPL-2.0-only
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.symbol.SourceType;
import ghidra.program.model.symbol.Symbol;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

public class DecompileSelected extends GhidraScript {
    private static boolean isDefaultName(Symbol s) {
        return s == null || s.getSource() == SourceType.DEFAULT || s.getSource() == SourceType.ANALYSIS;
    }

    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        Set<String> wanted = new HashSet<>(Files.readAllLines(Path.of(args[0])));
        Path out = Path.of(args[1]);
        Files.createDirectories(out);
        Map<String, Function> byKey = new HashMap<>();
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
            if (wanted.contains(key)) {
                byKey.put(key, f);
            }
        }
        DecompInterface d = new DecompInterface();
        d.openProgram(currentProgram);
        int i = 0;
        StringBuilder index = new StringBuilder();
        for (String key : wanted) {
            Function f = byKey.get(key);
            if (f == null) {
                index.append("MISSING\t").append(key).append("\n");
                continue;
            }
            DecompileResults r = d.decompileFunction(f, 120, monitor);
            String c = r.decompileCompleted() ? r.getDecompiledFunction().getC() : ("// decompile failed: " + r.getErrorMessage());
            String file = String.format("%03d.c", i++);
            Files.writeString(out.resolve(file), "// key: " + key + "\n// entry: 0x" + Long.toHexString(f.getEntryPoint().getOffset()) + "\n" + c, StandardCharsets.UTF_8);
            index.append(file).append("\t").append(key).append("\t0x").append(Long.toHexString(f.getEntryPoint().getOffset())).append("\n");
        }
        Files.writeString(out.resolve("index.tsv"), index.toString(), StandardCharsets.UTF_8);
        d.dispose();
        println("DecompileSelected wrote " + i);
    }
}
