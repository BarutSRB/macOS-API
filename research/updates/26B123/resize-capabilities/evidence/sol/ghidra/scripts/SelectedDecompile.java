// SPDX-License-Identifier: GPL-2.0-only
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.symbol.Reference;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

public class SelectedDecompile extends GhidraScript {
    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        Path out = Path.of(args[1]);
        Files.createDirectories(out);
        StringBuilder index = new StringBuilder();
        DecompInterface decompiler = new DecompInterface();
        try {
            if (!decompiler.openProgram(currentProgram)) {
                throw new IllegalStateException("Decompiler could not open the imported program");
            }
            for (String line : Files.readAllLines(Path.of(args[0]))) {
                String[] fields = line.split("\t", 3);
                Address address = toAddr(Long.parseUnsignedLong(fields[0].substring(2), 16));
                Function function = getFunctionAt(address);
                if (function == null) {
                    disassemble(address);
                    function = createFunction(address, fields[2]);
                    println("Created selected function from validated nm and LC_FUNCTION_STARTS: " + address);
                }
                if (function == null) {
                    throw new IllegalStateException("Control function missing at " + address);
                }
                DecompileResults result = decompiler.decompileFunction(function, 60, monitor);
                if (!result.decompileCompleted() || result.getDecompiledFunction() == null) {
                    throw new IllegalStateException("Control decompilation failed: " + result.getErrorMessage());
                }
                Files.writeString(out.resolve(fields[1] + ".c"), result.getDecompiledFunction().getC(), StandardCharsets.UTF_8);
                StringBuilder assembly = new StringBuilder();
                StringBuilder references = new StringBuilder();
                int count = 0;
                for (Instruction instruction : currentProgram.getListing().getInstructions(function.getBody(), true)) {
                    assembly.append(instruction.getAddress()).append("\t").append(instruction.toString()).append("\n");
                    for (Reference reference : instruction.getReferencesFrom()) {
                        Address target = reference.getToAddress();
                        references.append(instruction.getAddress()).append("\t").append(target).append("\t")
                            .append(currentProgram.getMemory().contains(target)).append("\t").append(reference.getReferenceType()).append("\n");
                    }
                    count++;
                }
                Files.writeString(out.resolve(fields[1] + ".asm"), assembly, StandardCharsets.UTF_8);
                Files.writeString(out.resolve(fields[1] + ".references.tsv"), references, StandardCharsets.UTF_8);
                index.append(fields[1]).append("\t").append(function.getEntryPoint()).append("\t")
                    .append(function.getName()).append("\t").append(function.getBody().getNumAddresses()).append("\t").append(count).append("\n");
            }
            Files.writeString(out.resolve("index.tsv"), index, StandardCharsets.UTF_8);
            Files.writeString(out.resolve("program.txt"), currentProgram.getName() + "\n" + currentProgram.getLanguageID() + "\n" +
                currentProgram.getImageBase() + "\n" + currentProgram.getFunctionManager().getFunctionCount() + "\n", StandardCharsets.UTF_8);
        } finally {
            decompiler.dispose();
        }
        println("ControlDecompile wrote " + index.toString().lines().count() + " controls");
    }
}
