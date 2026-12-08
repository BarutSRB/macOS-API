import ghidra.app.script.GhidraScript;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressSet;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.SourceType;
import java.nio.file.Files;
import java.nio.file.Path;

public class ExtractExactFunctions extends GhidraScript {
 public void run() throws Exception {
  String[] args=getScriptArgs();Path out=Path.of(args[1]);Files.createDirectories(out);
  StringBuilder index=new StringBuilder();DecompInterface d=new DecompInterface();
  try {
   if(!d.openProgram(currentProgram))throw new IllegalStateException("Cannot open decompiler");
   for(String row:Files.readAllLines(Path.of(args[0]))) {
    String[] f=row.split("\t",4);Address a=toAddr(Long.parseUnsignedLong(f[0],16));Address end=toAddr(Long.parseUnsignedLong(f[1],16));
    AddressSet body=new AddressSet(a,end.subtract(1));AddressSet starts=new AddressSet();
    for(Address p=a;p.compareTo(end)<0;p=p.add(4))starts.add(p);
    DisassembleCommand cmd=new DisassembleCommand(starts,body,false);cmd.enableCodeAnalysis(false);cmd.applyTo(currentProgram,monitor);
    Function fun=getFunctionAt(a);
    if(fun==null)fun=currentProgram.getFunctionManager().createFunction(f[2],a,body,SourceType.IMPORTED);
    if(fun==null)throw new IllegalStateException("Cannot create bounded function at "+a);
    fun.setBody(body);
    StringBuilder assembly=new StringBuilder(),refs=new StringBuilder();int count=0,missing=0;
    for(Address p=a;p.compareTo(end)<0;p=p.add(4)) {
     Instruction ins=getInstructionAt(p);
     if(ins==null){assembly.append(p).append("\t<not decoded>\n");missing++;continue;}
     assembly.append(p).append("\t").append(ins.toString()).append("\n");count++;
     for(Reference r:ins.getReferencesFrom()) {
      var sym=currentProgram.getSymbolTable().getPrimarySymbol(r.getToAddress());
      refs.append(p).append("\t").append(r.getToAddress()).append("\t").append(r.getReferenceType()).append("\t").append(sym==null?"?":sym.getName()).append("\n");
     }
    }
    Files.writeString(out.resolve(f[2]+".asm"),assembly);
    Files.writeString(out.resolve(f[2]+".references.tsv"),refs);
    DecompileResults result=d.decompileFunction(fun,120,monitor);
    String status=result.decompileCompleted()&&result.getDecompiledFunction()!=null?"complete":"unavailable:"+result.getErrorMessage();
    Files.writeString(out.resolve(f[2]+".c"),status.equals("complete")?result.getDecompiledFunction().getC():"/* "+status+" */\n");
    index.append(f[2]).append("\t").append(a).append("\t").append(end).append("\t").append(count).append("\t").append(missing).append("\t").append(status.replace('\n',' ')).append("\t").append(f[3]).append("\n");
    println("Exported "+f[2]+" instructions="+count+" missing="+missing+" decompile="+status);
   }
  }finally{d.dispose();}
  Files.writeString(out.resolve("index.tsv"),index);
 }
}
