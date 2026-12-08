# dyld_info -disassemble /usr/lib/libAccessibility.dylib (live cache, macOS 27.3 26C60), lines 38850-39400 of the full dump
__AXAPIUsageLiveActivityHiddenForClient:
0x18E383E8C   cbz      x0, 0x18e383f00      
0x18E383E90   pacibsp                       
0x18E383E94   stp      x20, x19, [sp, #-0x20]! 
0x18E383E98   stp      x29, x30, [sp, #0x10] 
0x18E383E9C   add      x29, sp, #0x10       
0x18E383EA0   mov      x19, x0              
0x18E383EA4   bl       0x1900f42a0          
0x18E383EA8   mov      x20, x0              
0x18E383EAC   bl       0x1900f4480          
0x18E383EB0   cmp      x20, x0              
0x18E383EB4   b.ne     0x18e383ef0          
0x18E383EB8   mov      x0, x19              
0x18E383EBC   bl       0x1900f4450          
0x18E383EC0   cmp      x0, #0x1             
0x18E383EC4   b.lt     0x18e383ef0          
0x18E383EC8   bl       __AXAPIUsageCopyLiveActivityHiddenClients 
0x18E383ECC   bl       0x190108de0          
0x18E383ED0   mov      x20, x0              
0x18E383ED4   mov      x2, x19              
0x18E383ED8   bl       0x19004a1b0          
0x18E383EDC   mov      x19, x0              
0x18E383EE0   mov      x0, x20              
0x18E383EE4   bl       0x190108fa0          
0x18E383EE8   mov      x0, x19              
0x18E383EEC   b        0x18e383ef4          
0x18E383EF0   mov      w0, #0x0             
0x18E383EF4   ldp      x29, x30, [sp, #0x10] 
0x18E383EF8   ldp      x20, x19, [sp], #0x20 
0x18E383EFC   autibsp                       
0x18E383F00   ret                           
__AXAPIUsageCopyLiveActivityHiddenClients:
0x18E383F04   pacibsp                       
0x18E383F08   sub      sp, sp, #0x130       
0x18E383F0C   stp      x28, x27, [sp, #0xd0] 
0x18E383F10   stp      x26, x25, [sp, #0xe0] 
0x18E383F14   stp      x24, x23, [sp, #0xf0] 
0x18E383F18   stp      x22, x21, [sp, #0x100] 
0x18E383F1C   stp      x20, x19, [sp, #0x110] 
0x18E383F20   stp      x29, x30, [sp, #0x120] 
0x18E383F24   add      x29, sp, #0x120      
0x18E383F28   adrp     x8, 335468           ; 0x1e01ef000
0x18E383F2C   ldr      x8, [x8, #0x608]     
0x18E383F30   ldr      x8, [x8]             
0x18E383F34   stur     x8, [x29, #-0x58]    
0x18E383F38   adrp     x8, 335365           ; 0x1e0188000
0x18E383F3C   ldr      x8, [x8, #0x180]     
0x18E383F40   ldr      x19, [x8]            
0x18E383F44   adrp     x8, 335365           ; 0x1e0188000
0x18E383F48   ldr      x8, [x8, #0x150]     
0x18E383F4C   ldr      x20, [x8]            
0x18E383F50   adrp     x21, 346597          ; 0x1e2d68000
0x18E383F54   add      x21, x21, #0x188     
0x18E383F58   mov      x0, x21              
0x18E383F5C   mov      x1, x19              
0x18E383F60   mov      x2, x20              
0x18E383F64   bl       0x1900ff660          
0x18E383F68   adrp     x0, 346597           ; 0x1e2d68000
0x18E383F6C   add      x0, x0, #0x1a8       
0x18E383F70   mov      x1, x21              
0x18E383F74   mov      x2, x19              
0x18E383F78   mov      x3, x20              
0x18E383F7C   bl       0x1900ff630          
0x18E383F80   mov      x20, x0              
0x18E383F84   adrp     x8, 335364           ; 0x1e0187000
0x18E383F88   ldr      x0, [x8, #0x6d0]     
0x18E383F8C   bl       0x190067870          
0x18E383F90   bl       0x190108de0          
0x18E383F94   mov      x19, x0              
0x18E383F98   adrp     x8, 335364           ; 0x1e0187000
0x18E383F9C   ldr      x0, [x8, #0x5e8]     
0x18E383FA0   bl       0x190108f40          
0x18E383FA4   mov      x1, x0               
0x18E383FA8   mov      x0, x20              
0x18E383FAC   bl       0x190108f50          
0x18E383FB0   tbz      w0, #0x0, 0x18e384080 
0x18E383FB4   movi.2d  v0, #0000000000000000 
0x18E383FB8   stp      q0, q0, [sp, #0x20]  
0x18E383FBC   stp      q0, q0, [sp]         
0x18E383FC0   mov      x0, x20              
0x18E383FC4   bl       0x190108fb0          
0x18E383FC8   mov      x21, x0              
0x18E383FCC   mov      x2, sp               
0x18E383FD0   add      x3, sp, #0x48        
0x18E383FD4   mov      w4, #0x10            
0x18E383FD8   bl       0x19004b9f0          
0x18E383FDC   cbz      x0, 0x18e384078      
0x18E383FE0   mov      x22, x0              
0x18E383FE4   ldr      x8, [sp, #0x10]      
0x18E383FE8   ldr      x24, [x8]            
0x18E383FEC   adrp     x25, 335378          ; 0x1e0195000
0x18E383FF0   b        0x18e384010          
0x18E383FF4   mov      x2, sp               
0x18E383FF8   add      x3, sp, #0x48        
0x18E383FFC   mov      x0, x21              
0x18E384000   mov      w4, #0x10            
0x18E384004   bl       0x19004b9f0          
0x18E384008   mov      x22, x0              
0x18E38400C   cbz      x0, 0x18e384078      
0x18E384010   mov      x26, #0x0            
0x18E384014   b        0x18e384024          
0x18E384018   add      x26, x26, #0x1       
0x18E38401C   subs     x22, x22, #0x1       
0x18E384020   b.eq     0x18e383ff4          
0x18E384024   ldr      x8, [sp, #0x10]      
0x18E384028   ldr      x8, [x8]             
0x18E38402C   cmp      x8, x24              
0x18E384030   b.eq     0x18e38403c          
0x18E384034   mov      x0, x21              
0x18E384038   bl       0x190108e50          
0x18E38403C   ldr      x8, [sp, #0x8]       
0x18E384040   ldr      x23, [x8, x26, lsl #3] 
0x18E384044   ldr      x0, [x25, #0xa90]    
0x18E384048   bl       0x190108f40          
0x18E38404C   mov      x1, x0               
0x18E384050   mov      x0, x23              
0x18E384054   bl       0x190108f50          
0x18E384058   tbz      w0, #0x0, 0x18e384018 
0x18E38405C   mov      x0, x23              
0x18E384060   bl       0x190062550          
0x18E384064   cbz      x0, 0x18e384018      
0x18E384068   mov      x0, x19              
0x18E38406C   mov      x2, x23              
0x18E384070   bl       0x190040e20          
0x18E384074   b        0x18e384018          
0x18E384078   mov      x0, x21              
0x18E38407C   bl       0x190108fa0          
0x18E384080   mov      x0, x20              
0x18E384084   bl       0x190108fa0          
0x18E384088   ldur     x8, [x29, #-0x58]    
0x18E38408C   adrp     x9, 335467           ; 0x1e01ef000
0x18E384090   ldr      x9, [x9, #0x608]     
0x18E384094   ldr      x9, [x9]             
0x18E384098   cmp      x9, x8               
0x18E38409C   b.ne     0x18e3840d4          
0x18E3840A0   mov      x0, x19              
0x18E3840A4   ldp      x29, x30, [sp, #0x120] 
0x18E3840A8   ldp      x20, x19, [sp, #0x110] 
0x18E3840AC   ldp      x22, x21, [sp, #0x100] 
0x18E3840B0   ldp      x24, x23, [sp, #0xf0] 
0x18E3840B4   ldp      x26, x25, [sp, #0xe0] 
0x18E3840B8   ldp      x28, x27, [sp, #0xd0] 
0x18E3840BC   add      sp, sp, #0x130       
0x18E3840C0   autibsp                       
0x18E3840C4   eor      x16, x30, x30, lsl #1 
0x18E3840C8   tbz      x16, #0x3e, 0x18e3840d0 
0x18E3840CC   brk      #0xc471              
0x18E3840D0   b        0x190108dc0          
0x18E3840D4   bl       0x1900f5ad0          
__AXAPIUsageSetLiveActivityHiddenForClient:
0x18E3840D8   pacibsp                       
0x18E3840DC   sub      sp, sp, #0x70        
0x18E3840E0   stp      x22, x21, [sp, #0x40] 
0x18E3840E4   stp      x20, x19, [sp, #0x50] 
0x18E3840E8   stp      x29, x30, [sp, #0x60] 
0x18E3840EC   add      x29, sp, #0x60       
0x18E3840F0   cbz      x0, 0x18e384194      
0x18E3840F4   mov      x19, x1              
0x18E3840F8   mov      x20, x0              
0x18E3840FC   bl       0x1900f42a0          
0x18E384100   mov      x21, x0              
0x18E384104   bl       0x1900f4480          
0x18E384108   cmp      x21, x0              
0x18E38410C   b.ne     0x18e384194          
0x18E384110   mov      x0, x20              
0x18E384114   bl       0x1900f4450          
0x18E384118   cmp      x0, #0x0             
0x18E38411C   b.le     0x18e384194          
0x18E384120   mov      x0, x20              
0x18E384124   bl       0x190108fb0          
0x18E384128   mov      x8, sp               
0x18E38412C   adrp     x16, 335467          ; 0x1e01ef000
0x18E384130   ldr      x16, [x16, #0x5e8]   
0x18E384134   mov      x17, x8              
0x18E384138   movk     x17, #0x6ae1, lsl #48 
0x18E38413C   pacda    x16, x17             
0x18E384140   str      x16, [sp]            
0x18E384144   adrp     x9, 10               ; 0x18e38e000
0x18E384148   ldr      d0, [x9, #0x868]     
0x18E38414C   str      d0, [sp, #0x8]       
0x18E384150   add      x8, x8, #0x10        
0x18E384154   adrp     x16, 0               ; 0x18e384000
0x18E384158   add      x16, x16, #0x49c     ; ____AXAPIUsageSetLiveActivityHiddenForClient_block_invoke
0x18E38415C   pacia    x16, x8              
0x18E384160   adrp     x8, 346589           ; 0x1e2d61000
0x18E384164   add      x8, x8, #0x7b8       ; ___block_descriptor_41_e8_32s_e29_v16?0"NSMutableOrderedSet"8l
0x18E384168   stp      x16, x8, [sp, #0x10] 
0x18E38416C   strb     w19, [sp, #0x28]     
0x18E384170   str      x0, [sp, #0x20]      
0x18E384174   bl       0x190108fb0          
0x18E384178   mov      x19, x0              
0x18E38417C   mov      x0, sp               
0x18E384180   bl       __AXAPIUsageUpdateLiveActivityHiddenClients 
0x18E384184   mov      x20, x0              
0x18E384188   ldr      x0, [sp, #0x20]      
0x18E38418C   bl       0x190108fa0          
0x18E384190   b        0x18e3841c4          
0x18E384194   adrp     x8, 390813           ; 0x1eda21000
0x18E384198   ldr      x8, [x8, #0x3d8]     ; _AXLogCommon.onceToken
0x18E38419C   cmn      x8, #0x1             
0x18E3841A0   b.ne     0x18e384210          
0x18E3841A4   adrp     x8, 390813           ; 0x1eda21000
0x18E3841A8   ldr      x0, [x8, #0x3e0]     ; _AXLogCommon.__logObj
0x18E3841AC   bl       0x190108fb0          
0x18E3841B0   mov      x19, x0              
0x18E3841B4   mov      w1, #0x10            
0x18E3841B8   bl       0x1900f60d0          
0x18E3841BC   cbnz     w0, 0x18e3841e4      
0x18E3841C0   mov      w20, #0x0            
0x18E3841C4   mov      x0, x19              
0x18E3841C8   bl       0x190108fa0          
0x18E3841CC   mov      x0, x20              
0x18E3841D0   ldp      x29, x30, [sp, #0x60] 
0x18E3841D4   ldp      x20, x19, [sp, #0x50] 
0x18E3841D8   ldp      x22, x21, [sp, #0x40] 
0x18E3841DC   add      sp, sp, #0x70        
0x18E3841E0   retab                         
0x18E3841E4   strh     wzr, [sp, #0x30]     
0x18E3841E8   adrp     x0, -38              ; 0x18e35e000
0x18E3841EC   add      x0, x0, #0x0         
0x18E3841F0   adrp     x3, 19               ; 0x18e397000
0x18E3841F4   add      x3, x3, #0x7f6       
0x18E3841F8   add      x4, sp, #0x30        
0x18E3841FC   mov      x1, x19              
0x18E384200   mov      w2, #0x10            
0x18E384204   mov      w5, #0x2             
0x18E384208   bl       0x1900f5b60          
0x18E38420C   b        0x18e3841c0          
0x18E384210   adrp     x0, 390813           ; 0x1eda21000
0x18E384214   add      x0, x0, #0x3d8       ; _AXLogCommon.onceToken
0x18E384218   adrp     x1, 346590           ; 0x1e2d62000
0x18E38421C   add      x1, x1, #0x88        ; ___block_literal_global.15
0x18E384220   bl       0x190108500          
0x18E384224   b        0x18e3841a4          
__AXAPIUsageUpdateLiveActivityHiddenClients:
0x18E384228   pacibsp                       
0x18E38422C   sub      sp, sp, #0x70        
0x18E384230   stp      x26, x25, [sp, #0x20] 
0x18E384234   stp      x24, x23, [sp, #0x30] 
0x18E384238   stp      x22, x21, [sp, #0x40] 
0x18E38423C   stp      x20, x19, [sp, #0x50] 
0x18E384240   stp      x29, x30, [sp, #0x60] 
0x18E384244   add      x29, sp, #0x60       
0x18E384248   bl       0x190108fb0          
0x18E38424C   mov      x21, x0              
0x18E384250   adrp     x0, 381769           ; 0x1eb6cd000
0x18E384254   add      x0, x0, #0xc38       ; __AXAPIUsageLiveActivityHiddenClientsLock
0x18E384258   bl       0x190109180          
0x18E38425C   bl       __AXAPIUsageCopyLiveActivityHiddenClients 
0x18E384260   bl       0x190108de0          
0x18E384264   mov      x19, x0              
0x18E384268   bl       0x190065700          
0x18E38426C   mov      x20, x0              
0x18E384270   mov      x8, x21              
0x18E384274   ldr      x9, [x8, #0x10]!     
0x18E384278   mov      x0, x21              
0x18E38427C   mov      x1, x20              
0x18E384280   blraa    x9, x8               
0x18E384284   mov      x0, x21              
0x18E384288   bl       0x190108fa0          
0x18E38428C   mov      x0, x20              
0x18E384290   mov      x2, x19              
0x18E384294   bl       0x19005f0b0          
0x18E384298   cbz      w0, 0x18e3842b0      
0x18E38429C   adrp     x0, 381769           ; 0x1eb6cd000
0x18E3842A0   add      x0, x0, #0xc38       ; __AXAPIUsageLiveActivityHiddenClientsLock
0x18E3842A4   bl       0x1901091a0          
0x18E3842A8   mov      w23, #0x1            
0x18E3842AC   b        0x18e384408          
0x18E3842B0   mov      x0, x20              
0x18E3842B4   bl       0x190108fb0          
0x18E3842B8   mov      x21, x0              
0x18E3842BC   bl       0x19004b9e0          
0x18E3842C0   cbz      x0, 0x18e3842e8      
0x18E3842C4   mov      x0, x21              
0x18E3842C8   bl       0x190043960          
0x18E3842CC   bl       0x190108de0          
0x18E3842D0   mov      x23, x0              
0x18E3842D4   bl       0x19004b540          
0x18E3842D8   mov      x22, x0              
0x18E3842DC   mov      x0, x23              
0x18E3842E0   bl       0x190108fa0          
0x18E3842E4   b        0x18e3842ec          
0x18E3842E8   mov      x22, #0x0            
0x18E3842EC   adrp     x8, 335364           ; 0x1e0188000
0x18E3842F0   ldr      x8, [x8, #0x180]     
0x18E3842F4   ldr      x23, [x8]            
0x18E3842F8   adrp     x8, 335364           ; 0x1e0188000
0x18E3842FC   ldr      x8, [x8, #0x150]     
0x18E384300   ldr      x24, [x8]            
0x18E384304   adrp     x0, 346596           ; 0x1e2d68000
0x18E384308   add      x0, x0, #0x1a8       
0x18E38430C   adrp     x25, 346596          ; 0x1e2d68000
0x18E384310   add      x25, x25, #0x188     
0x18E384314   mov      x1, x22              
0x18E384318   mov      x2, x25              
0x18E38431C   mov      x3, x23              
0x18E384320   mov      x4, x24              
0x18E384324   bl       0x1900ff650          
0x18E384328   mov      x0, x25              
0x18E38432C   mov      x1, x23              
0x18E384330   mov      x2, x24              
0x18E384334   bl       0x1900ff660          
0x18E384338   mov      x25, x0              
0x18E38433C   bl       __AXAPIUsageCopyLiveActivityHiddenClients 
0x18E384340   bl       0x190108de0          
0x18E384344   mov      x24, x0              
0x18E384348   mov      x2, x21              
0x18E38434C   bl       0x19005f0b0          
0x18E384350   mov      x23, x0              
0x18E384354   mov      x0, x24              
0x18E384358   bl       0x190108fa0          
0x18E38435C   adrp     x8, 390813           ; 0x1eda21000
0x18E384360   ldr      x8, [x8, #0x3d8]     ; _AXLogCommon.onceToken
0x18E384364   cmn      x8, #0x1             
0x18E384368   b.ne     0x18e384484          
0x18E38436C   adrp     x8, 390813           ; 0x1eda21000
0x18E384370   ldr      x0, [x8, #0x3e0]     ; _AXLogCommon.__logObj
0x18E384374   bl       0x190108fb0          
0x18E384378   mov      x24, x0              
0x18E38437C   cbz      w23, 0x18e3843cc     
0x18E384380   mov      w1, #0x0             
0x18E384384   bl       0x1900f60d0          
0x18E384388   cbz      w0, 0x18e3843d8      
0x18E38438C   mov      x0, x21              
0x18E384390   bl       0x19004b9e0          
0x18E384394   adrp     x8, 10               ; 0x18e38e000
0x18E384398   ldr      d0, [x8, #0x8f8]     
0x18E38439C   str      s0, [sp]             
0x18E3843A0   stur     x0, [sp, #0x4]       
0x18E3843A4   adrp     x0, -38              ; 0x18e35e000
0x18E3843A8   add      x0, x0, #0x0         
0x18E3843AC   adrp     x3, 19               ; 0x18e397000
0x18E3843B0   add      x3, x3, #0xee8       
0x18E3843B4   mov      x4, sp               
0x18E3843B8   mov      x1, x24              
0x18E3843BC   mov      w2, #0x0             
0x18E3843C0   mov      w5, #0xc             
0x18E3843C4   bl       0x1900f5b80          
0x18E3843C8   b        0x18e3843d8          
0x18E3843CC   mov      w1, #0x10            
0x18E3843D0   bl       0x1900f60d0          
0x18E3843D4   cbnz     w0, 0x18e384438      
0x18E3843D8   mov      x0, x24              
0x18E3843DC   bl       0x190108fa0          
0x18E3843E0   mov      x0, x22              
0x18E3843E4   bl       0x190108fa0          
0x18E3843E8   mov      x0, x21              
0x18E3843EC   bl       0x190108fa0          
0x18E3843F0   adrp     x0, 381769           ; 0x1eb6cd000
0x18E3843F4   add      x0, x0, #0xc38       ; __AXAPIUsageLiveActivityHiddenClientsLock
0x18E3843F8   bl       0x1901091a0          
0x18E3843FC   adrp     x0, 16               ; 0x18e394000
0x18E384400   add      x0, x0, #0x861       
0x18E384404   bl       0x190108d10          
0x18E384408   mov      x0, x20              
0x18E38440C   bl       0x190108fa0          
0x18E384410   mov      x0, x19              
0x18E384414   bl       0x190108fa0          
0x18E384418   mov      x0, x23              
0x18E38441C   ldp      x29, x30, [sp, #0x60] 
0x18E384420   ldp      x20, x19, [sp, #0x50] 
0x18E384424   ldp      x22, x21, [sp, #0x40] 
0x18E384428   ldp      x24, x23, [sp, #0x30] 
0x18E38442C   ldp      x26, x25, [sp, #0x20] 
0x18E384430   add      sp, sp, #0x70        
0x18E384434   retab                         
0x18E384438   mov      x0, x21              
0x18E38443C   bl       0x19004b9e0          
0x18E384440   adrp     x8, 10               ; 0x18e38e000
0x18E384444   ldr      d0, [x8, #0x8f0]     
0x18E384448   str      s0, [sp]             
0x18E38444C   stur     x0, [sp, #0x4]       
0x18E384450   mov      w8, #0x400           
0x18E384454   strh     w8, [sp, #0xc]       
0x18E384458   stur     w25, [sp, #0xe]      
0x18E38445C   adrp     x0, -38              ; 0x18e35e000
0x18E384460   add      x0, x0, #0x0         
0x18E384464   adrp     x3, 19               ; 0x18e397000
0x18E384468   add      x3, x3, #0xf15       
0x18E38446C   mov      x4, sp               
0x18E384470   mov      x1, x24              
0x18E384474   mov      w2, #0x10            
0x18E384478   mov      w5, #0x12            
0x18E38447C   bl       0x1900f5b60          
0x18E384480   b        0x18e3843d8          
0x18E384484   adrp     x0, 390813           ; 0x1eda21000
0x18E384488   add      x0, x0, #0x3d8       ; _AXLogCommon.onceToken
0x18E38448C   adrp     x1, 346590           ; 0x1e2d62000
0x18E384490   add      x1, x1, #0x88        ; ___block_literal_global.15
0x18E384494   bl       0x190108500          
0x18E384498   b        0x18e38436c          
____AXAPIUsageSetLiveActivityHiddenForClient_block_invoke:
0x18E38449C   ldrb     w8, [x0, #0x28]      
0x18E3844A0   ldr      x2, [x0, #0x20]      
0x18E3844A4   mov      x0, x1               
0x18E3844A8   cbz      w8, 0x18e3844b0      
0x18E3844AC   b        0x190040e20          
0x18E3844B0   b        0x19006dfb0          
__AXAPIUsagePruneLiveActivityHiddenClients:
0x18E3844B4   pacibsp                       
0x18E3844B8   sub      sp, sp, #0x60        
0x18E3844BC   stp      x20, x19, [sp, #0x40] 
0x18E3844C0   stp      x29, x30, [sp, #0x50] 
0x18E3844C4   add      x29, sp, #0x50       
0x18E3844C8   cbz      x0, 0x18e384560      
0x18E3844CC   mov      x19, x0              
0x18E3844D0   bl       0x1900f42a0          
0x18E3844D4   mov      x20, x0              
0x18E3844D8   bl       0x1900f4120          
0x18E3844DC   cmp      x20, x0              
0x18E3844E0   b.ne     0x18e384560          
0x18E3844E4   adrp     x8, 335363           ; 0x1e0187000
0x18E3844E8   ldr      x0, [x8, #0x730]     
0x18E3844EC   mov      x2, x19              
0x18E3844F0   bl       0x190082090          
0x18E3844F4   bl       0x190108de0          
0x18E3844F8   add      x8, sp, #0x8         
0x18E3844FC   adrp     x16, 335467          ; 0x1e01ef000
0x18E384500   ldr      x16, [x16, #0x5e8]   
0x18E384504   mov      x17, x8              
0x18E384508   movk     x17, #0x6ae1, lsl #48 
0x18E38450C   pacda    x16, x17             
0x18E384510   str      x16, [sp, #0x8]      
0x18E384514   adrp     x9, 10               ; 0x18e38e000
0x18E384518   ldr      d0, [x9, #0x868]     
0x18E38451C   str      d0, [sp, #0x10]      
0x18E384520   add      x8, x8, #0x10        
0x18E384524   adrp     x16, 0               ; 0x18e384000
0x18E384528   add      x16, x16, #0x5f0     ; ____AXAPIUsagePruneLiveActivityHiddenClients_block_invoke
0x18E38452C   pacia    x16, x8              
0x18E384530   adrp     x8, 346589           ; 0x1e2d61000
0x18E384534   add      x8, x8, #0x7e8       ; ___block_descriptor_40_e8_32s_e29_v16?0"NSMutableOrderedSet"8l
0x18E384538   stp      x16, x8, [sp, #0x18] 
0x18E38453C   str      x0, [sp, #0x28]      
0x18E384540   bl       0x190108fb0          
0x18E384544   mov      x19, x0              
0x18E384548   add      x0, sp, #0x8         
0x18E38454C   bl       __AXAPIUsageUpdateLiveActivityHiddenClients 
0x18E384550   mov      x20, x0              
0x18E384554   ldr      x0, [sp, #0x28]      
0x18E384558   bl       0x190108fa0          
0x18E38455C   b        0x18e384590          
0x18E384560   adrp     x8, 390813           ; 0x1eda21000
0x18E384564   ldr      x8, [x8, #0x3d8]     ; _AXLogCommon.onceToken
0x18E384568   cmn      x8, #0x1             
0x18E38456C   b.ne     0x18e3845d8          
0x18E384570   adrp     x8, 390813           ; 0x1eda21000
0x18E384574   ldr      x0, [x8, #0x3e0]     ; _AXLogCommon.__logObj
0x18E384578   bl       0x190108fb0          
0x18E38457C   mov      x19, x0              
0x18E384580   mov      w1, #0x10            
0x18E384584   bl       0x1900f60d0          
0x18E384588   cbnz     w0, 0x18e3845ac      
0x18E38458C   mov      w20, #0x0            
0x18E384590   mov      x0, x19              
0x18E384594   bl       0x190108fa0          
0x18E384598   mov      x0, x20              
0x18E38459C   ldp      x29, x30, [sp, #0x50] 
0x18E3845A0   ldp      x20, x19, [sp, #0x40] 
0x18E3845A4   add      sp, sp, #0x60        
0x18E3845A8   retab                         
0x18E3845AC   sturh    wzr, [x29, #-0x20]   
0x18E3845B0   adrp     x0, -38              ; 0x18e35e000
0x18E3845B4   add      x0, x0, #0x0         
0x18E3845B8   adrp     x3, 19               ; 0x18e397000
0x18E3845BC   add      x3, x3, #0x843       
0x18E3845C0   sub      x4, x29, #0x20       
0x18E3845C4   mov      x1, x19              
0x18E3845C8   mov      w2, #0x10            
0x18E3845CC   mov      w5, #0x2             
0x18E3845D0   bl       0x1900f5b60          
0x18E3845D4   b        0x18e38458c          
0x18E3845D8   adrp     x0, 390813           ; 0x1eda21000
0x18E3845DC   add      x0, x0, #0x3d8       ; _AXLogCommon.onceToken
0x18E3845E0   adrp     x1, 346590           ; 0x1e2d62000
0x18E3845E4   add      x1, x1, #0x88        ; ___block_literal_global.15
0x18E3845E8   bl       0x190108500          
0x18E3845EC   b        0x18e384570          
____AXAPIUsagePruneLiveActivityHiddenClients_block_invoke:
0x18E3845F0   pacibsp                       
0x18E3845F4   sub      sp, sp, #0x40        
0x18E3845F8   stp      x22, x21, [sp, #0x10] 
0x18E3845FC   stp      x20, x19, [sp, #0x20] 
0x18E384600   stp      x29, x30, [sp, #0x30] 
0x18E384604   add      x29, sp, #0x30       
0x18E384608   mov      x21, x0              
0x18E38460C   mov      x0, x1               
0x18E384610   bl       0x190108fb0          
0x18E384614   mov      x19, x0              
0x18E384618   bl       0x19004b9e0          
0x18E38461C   mov      x20, x0              
0x18E384620   ldr      x2, [x21, #0x20]     
0x18E384624   mov      x0, x19              
0x18E384628   bl       0x19005dc70          
0x18E38462C   mov      x0, x19              
0x18E384630   bl       0x19004b9e0          
0x18E384634   cmp      x0, x20              
0x18E384638   b.eq     0x18e3846b0          
0x18E38463C   adrp     x8, 390813           ; 0x1eda21000
0x18E384640   ldr      x8, [x8, #0x3d8]     ; _AXLogCommon.onceToken
0x18E384644   cmn      x8, #0x1             
0x18E384648   b.ne     0x18e3846cc          
0x18E38464C   adrp     x8, 390813           ; 0x1eda21000
0x18E384650   ldr      x0, [x8, #0x3e0]     ; _AXLogCommon.__logObj
0x18E384654   bl       0x190108fb0          
0x18E384658   mov      x21, x0              
0x18E38465C   mov      w1, #0x0             
0x18E384660   bl       0x1900f60d0          
0x18E384664   cbz      w0, 0x18e3846a8      
0x18E384668   mov      x0, x19              
0x18E38466C   bl       0x19004b9e0          
0x18E384670   sub      x8, x20, x0          
0x18E384674   adrp     x9, 10               ; 0x18e38e000
0x18E384678   ldr      d0, [x9, #0x8f8]     
0x18E38467C   str      s0, [sp]             
0x18E384680   stur     x8, [sp, #0x4]       
0x18E384684   adrp     x0, -38              ; 0x18e35e000
0x18E384688   add      x0, x0, #0x0         
0x18E38468C   adrp     x3, 19               ; 0x18e397000
0x18E384690   add      x3, x3, #0x88b       
0x18E384694   mov      x4, sp               
0x18E384698   mov      x1, x21              
0x18E38469C   mov      w2, #0x0             
0x18E3846A0   mov      w5, #0xc             
0x18E3846A4   bl       0x1900f5b80          
0x18E3846A8   mov      x0, x21              
0x18E3846AC   bl       0x190108fa0          
0x18E3846B0   mov      x0, x19              
0x18E3846B4   bl       0x190108fa0          
0x18E3846B8   ldp      x29, x30, [sp, #0x30] 
0x18E3846BC   ldp      x20, x19, [sp, #0x20] 
0x18E3846C0   ldp      x22, x21, [sp, #0x10] 
0x18E3846C4   add      sp, sp, #0x40        
0x18E3846C8   retab                         
0x18E3846CC   adrp     x0, 390813           ; 0x1eda21000
0x18E3846D0   add      x0, x0, #0x3d8       ; _AXLogCommon.onceToken
0x18E3846D4   adrp     x1, 346590           ; 0x1e2d62000
0x18E3846D8   add      x1, x1, #0x88        ; ___block_literal_global.15
0x18E3846DC   bl       0x190108500          
0x18E3846E0   b        0x18e38464c          
__AXSSetMotionCuesActive:
0x18E3846E4   pacibsp                       
0x18E3846E8   sub      sp, sp, #0x40        
0x18E3846EC   stp      x22, x21, [sp, #0x10] 
0x18E3846F0   stp      x20, x19, [sp, #0x20] 
0x18E3846F4   stp      x29, x30, [sp, #0x30] 
0x18E3846F8   add      x29, sp, #0x30       
0x18E3846FC   mov      x19, x0              
0x18E384700   adrp     x8, 381769           ; 0x1eb6cd000
0x18E384704   ldr      x8, [x8, #0x170]     ; _AXLogMotionCues.onceToken
