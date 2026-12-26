(Asm.Program
   [Asm.Function {name = "d"; global = true;
      instructions =
      [Asm.Mov {typ = Asm.Double; src = (Asm.Data "const.double.0");
         dst = (Asm.Reg Asm.XMM0)};
        Asm.Ret]};
     Asm.Function {name = "main"; global = true;
       instructions =
       [Asm.Binary {op = Asm.Sub; typ = Asm.Quadword; src = (Asm.Imm 16L);
          dst = (Asm.Reg Asm.SP)};
         (Asm.Call "d");
         Asm.Mov {typ = Asm.Double; src = (Asm.Reg Asm.XMM0);
           dst = (Asm.Stack -8)};
         Asm.Mov {typ = Asm.Double; src = (Asm.Stack -8);
           dst = (Asm.Reg Asm.XMM15)};
         Asm.Cmp {typ = Asm.Double; src = (Asm.Data "const.double.0");
           dst = (Asm.Reg Asm.XMM15)};
         Asm.Mov {typ = Asm.Longword; src = (Asm.Imm 0L);
           dst = (Asm.Stack -12)};
         (Asm.SetCC (Asm.E, (Asm.Stack -12)));
         Asm.Mov {typ = Asm.Longword; src = (Asm.Imm 0L);
           dst = (Asm.Reg Asm.AX)};
         (Asm.SetCC (Asm.NP, (Asm.Reg Asm.AX)));
         Asm.Binary {op = Asm.BwAnd; typ = Asm.Longword;
           src = (Asm.Reg Asm.AX); dst = (Asm.Stack -12)};
         Asm.Mov {typ = Asm.Longword; src = (Asm.Stack -12);
           dst = (Asm.Reg Asm.AX)};
         Asm.Ret]};
     Asm.StaticConstant {name = "const.double.0"; alignment = 8;
       init = (Ctype.DoubleInit 1.234e+78)}
     ])
