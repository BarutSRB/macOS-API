import ghidra.app.script.GhidraScript;
import java.nio.file.*;
public class FindCalls extends GhidraScript {
 public void run() throws Exception {
  var out=new StringBuilder();
  for(var f:currentProgram.getFunctionManager().getFunctions(true)){
   String n=f.getName();
   if(n.toLowerCase().matches(".*(showdesktop|wallpaperclick).*")){
    out.append("TARGET\t").append(f.getEntryPoint()).append("\t").append(n).append("\n");
    for(var ref:currentProgram.getReferenceManager().getReferencesTo(f.getEntryPoint())){var g=getFunctionContaining(ref.getFromAddress());out.append("CALL\t").append(ref.getFromAddress()).append("\t").append(g==null?"?":g.getEntryPoint()+"\t"+g.getName()).append("\n");}
   }
  }
  Files.writeString(Path.of(getScriptArgs()[0]),out);
 }
}
