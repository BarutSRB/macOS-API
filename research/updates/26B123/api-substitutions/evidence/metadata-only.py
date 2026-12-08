import ctypes as C,json,subprocess
O=C.CDLL('/usr/lib/libobjc.A.dylib')
F=C.CDLL('/System/Library/Frameworks/ScreenCaptureKit.framework/ScreenCaptureKit')
for name,args,ret in [('objc_getClass',[C.c_char_p],C.c_void_p),('sel_registerName',[C.c_char_p],C.c_void_p),('class_getClassMethod',[C.c_void_p,C.c_void_p],C.c_void_p),('method_getTypeEncoding',[C.c_void_p],C.c_char_p)]:
    fn=getattr(O,name);fn.argtypes=args;fn.restype=ret
cls=O.objc_getClass(b'SCShareableContent');sel=O.sel_registerName(b'fetchWindowForWindowID:withCompletionHandler:');method=O.class_getClassMethod(cls,sel) if cls else None
print(json.dumps({'os':subprocess.check_output(['/usr/bin/sw_vers'],text=True),'sip':subprocess.check_output(['/usr/bin/csrutil','status'],text=True),'class_present':bool(cls),'class_method_present':bool(method),'encoding':O.method_getTypeEncoding(method).decode() if method else None,'scope':'Self-process metadata lookup only; private selector is never invoked; no capture or permission request.'},indent=2))
