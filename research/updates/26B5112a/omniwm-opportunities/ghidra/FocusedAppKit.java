import ghidra.app.script.GhidraScript;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressSet;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.symbol.SourceType;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.charset.StandardCharsets;

public class FocusedAppKit extends GhidraScript {
    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        Path output = Path.of(args[1]);
        Files.createDirectories(output);
        DecompInterface decompiler = new DecompInterface();
        if (!decompiler.openProgram(currentProgram)) {
            throw new IllegalStateException(decompiler.getLastMessage());
        }
        try {
            for (String line : Files.readAllLines(Path.of(args[0]), StandardCharsets.UTF_8)) {
                String[] fields = line.split("\t", 3);
                Address start = toAddr(fields[0]);
                Address end = toAddr(fields[1]);
                AddressSet boundary = new AddressSet(start, end);
                DisassembleCommand disassembly = new DisassembleCommand(start, boundary, true);
                disassembly.applyTo(currentProgram, monitor);
                AddressSet body = new AddressSet();
                StringBuilder instructions = new StringBuilder();
                InstructionIterator iterator = currentProgram.getListing().getInstructions(boundary, true);
                while (iterator.hasNext()) {
                    Instruction instruction = iterator.next();
                    body.addRange(instruction.getAddress(), instruction.getMaxAddress());
                    instructions.append(instruction.getAddress()).append(": ").append(instruction).append("\n");
                }
                Function function = currentProgram.getFunctionManager().getFunctionAt(start);
                if (function == null) {
                    function = currentProgram.getFunctionManager().createFunction("focused_" + fields[0], start, body, SourceType.ANALYSIS);
                } else {
                    function.setBody(body);
                }
                String stem = fields[0];
                Files.writeString(output.resolve(stem + ".assembly.txt"), instructions, StandardCharsets.UTF_8);
                Files.writeString(output.resolve(stem + ".identity.txt"), "symbol=" + fields[2] + "\nentry=" + start + "\nsource_symbol_bound=" + end + "\nanalyzed_body=" + body + "\n", StandardCharsets.UTF_8);
                DecompileResults result = decompiler.decompileFunction(function, 30, monitor);
                String pseudocode = result.decompileCompleted() && result.getDecompiledFunction() != null ? result.getDecompiledFunction().getC() : "UNAVAILABLE: " + result.getErrorMessage();
                Files.writeString(output.resolve(stem + ".pseudo.c"), pseudocode, StandardCharsets.UTF_8);
                println("FOCUSED " + fields[0] + " " + fields[2] + " complete=" + result.decompileCompleted());
            }
        } finally {
            decompiler.dispose();
        }
    }
}
