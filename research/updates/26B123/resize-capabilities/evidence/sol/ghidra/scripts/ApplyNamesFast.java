// SPDX-License-Identifier: GPL-2.0-only
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.symbol.SourceType;
import ghidra.program.model.symbol.Symbol;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;

public class ApplyNamesFast extends GhidraScript {
    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        Map<String, String> options = getCurrentAnalysisOptionsAndValues(currentProgram);
        for (String key : options.keySet()) {
            String k = key.toLowerCase();
            if (k.startsWith("demangler") || key.equals("Non-Returning Functions - Discovered")) {
                setAnalysisOption(currentProgram, key, "false");
                println("disabled analyzer " + key);
            }
        }
        if (args.length == 0) {
            return;
        }
        List<String> lines = Files.readAllLines(Path.of(args[0]));
        int labelled = 0;
        for (String line : lines) {
            String[] parts = line.split("\t", 2);
            if (parts.length != 2) {
                continue;
            }
            Address a = toAddr(Long.parseUnsignedLong(parts[0].substring(2), 16));
            if (!currentProgram.getMemory().contains(a)) {
                continue;
            }
            Symbol s = currentProgram.getSymbolTable().createLabel(a, parts[1], SourceType.IMPORTED);
            s.setPrimary();
            labelled++;
        }
        println("ApplyNames labelled " + labelled + " of " + lines.size());
    }
}
