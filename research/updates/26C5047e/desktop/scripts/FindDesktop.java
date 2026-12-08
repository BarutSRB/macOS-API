import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
public class FindDesktop extends GhidraScript {
 public void run() throws Exception {
  var out=new StringBuilder();
  for(var f:currentProgram.getFunctionManager().getFunctions(true)){
   var n=f.getName();if(n.toLowerCase().matches(".*(desktop|wallpaper|appkitapplicationconnection|shouldaccept).*"))out.append("FUNCTION\t").append(f.getEntryPoint()).append("\t").append(f.getBody()).append("\t").append(n).append("\n");
  }
  var data=currentProgram.getListing().getDefinedData(true);
  while(data.hasNext()){
   var d=data.next();var v=d.getValue();if(!(v instanceof String))continue;String s=(String)v;
   if(s.contains("notifyClickDidEnd")||s.contains("handleClickDidEnd")||s.contains("desktopwindowowner")||s.contains("app-service")){
    out.append("STRING\t").append(d.getAddress()).append("\t").append(s).append("\n");
    for(var r:currentProgram.getReferenceManager().getReferencesTo(d.getAddress())){var f=getFunctionContaining(r.getFromAddress());out.append("REFERENCE\t").append(r.getFromAddress()).append("\t").append(r.getReferenceType()).append("\t").append(f==null?"?":f.getEntryPoint()+"\t"+f.getName()).append("\n");}
   }
  }
  Files.writeString(Path.of(getScriptArgs()[0]),out);
 }
}
