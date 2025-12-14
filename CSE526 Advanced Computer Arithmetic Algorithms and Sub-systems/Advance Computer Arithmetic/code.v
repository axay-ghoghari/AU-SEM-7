// 64 bit Carry Look Ahead Adder
module carry_look_ahead_adder_64_bit(A,B,Cin,S,P,G,Cout);

  input [63:0] A; // Input A
  input [63:0] B; // Input B
  input Cin; // Input Carry
  output wire [63:0] S; // Iutput Sum
  output wire Cout; // Output Carry
  wire [3:0] Pi; // 4 bit Intermediate Propagate
  wire [3:0] Gi; // 4 bit Intermediate Generate
  output wire P; // Output Propogate
  output wire G; // Output Generate
  wire [3:0] C; // 4 bit intermediate Cout

  assign C[0:0]={Cin}; // Assigning Cin to C[0]
 
  // 16 bit adder for first 16 bits
  carry_look_ahead_adder_16_bit inst10001(A[15:0],B[15:0],C[0],S[15:0],Pi[0],Gi[0]);    

  // 16 bit adder for 16-31 bits
  wire temp21; 
  myAND2 inst311(temp21,Pi[0],Cin);
  myOR2 inst321(C[1],Gi[0],temp21);
  carry_look_ahead_adder_16_bit inst10012(A[31:16],B[31:16],C[1],S[31:16],Pi[1],Gi[1]);

  // 16 bit adder for 32-47 bits
  wire temp22,temp41;
  myAND3 inst313(temp22,Pi[1],Pi[0],Cin);
  myAND2 inst501(temp41,Gi[0],Pi[1]);
  myOR3 inst341(C[2],Gi[1],temp41,temp22);
  carry_look_ahead_adder_16_bit inst10023(A[47:32],B[47:32],C[2],S[47:32],Pi[2],Gi[2]);

  // 16 bit adder for 48-63 bits
  wire temp23,temp42,temp43;
  myAND4 inst511(temp23,Pi[0],Pi[1],Pi[2],Cin);
  myAND3 inst351(temp42,Pi[1],Gi[0],Pi[2]);
  myAND2 inst521(temp43,Gi[1],Pi[2]);
  myOR4 inst361(C[3],Gi[2],temp23,temp42,temp43);
  carry_look_ahead_adder_16_bit inst10034(A[63:48],B[63:48],C[3],S[63:48],Pi[3],Gi[3]);

  // 64 bit of Generate and Propagate output 
  wire temp44,temp45,temp46;
  myAND4 inst551(temp44,Pi[3],Pi[2],Pi[1],Gi[0]);
  myAND3 inst561(temp45,Pi[3],Pi[2],Gi[1]);
  myAND2 inst571(temp46,Pi[3],Gi[2]);
  myOR4 inst531(G,Gi[3],temp44,temp45,temp46);
  myAND4 inst541(P,Pi[0],Pi[1],Pi[2],Pi[3]);

  // 64 bit of Carry output
  wire temp999,temp998,temp944,temp945,temp946,tempf;
  myAND4 inst600(temp999,Pi[3],Pi[2],Pi[1],Pi[0]);
  myAND2 inst601(temp998,temp999,Cin);
  myAND4 inst602(temp944,Pi[3],Pi[2],Pi[1],Gi[0]);
  myAND3 inst603(temp945,Pi[3],Pi[2],Gi[1]);
  myAND2 inst604(temp946,Pi[3],Gi[2]);
  myOR4 inst605(tempf,temp998,temp944,temp945,temp946);
  myOR2 inst606(Cout,tempf,Gi[3]);

endmodule


// 16 bit Carry Look Ahead Adder
module carry_look_ahead_adder_16_bit(A,B,Cin,S,P,G);

  input [15:0] A; // Input A
  input [15:0] B; // Input B
  input Cin; // Input carry
  output wire [15:0] S; // Output Sum
  wire [3:0] C; // Cutput Carry
  wire [3:0] Pi; // 4 bit Intermediate Propagate
  wire [3:0] Gi; // 4 bit Intermediate Generate
  output wire P; // output Propagate
  output wire G; // output Generate

  assign C[0:0]={Cin}; 

  // 4 bit adder for first 4 bits
  carry_look_ahead_adder_4_bit inst1000(A[3:0],B[3:0],C[0],S[3:0],Pi[0],Gi[0]);    

  // 4 bit adder for 4-7 bits
  wire temp21;
  myAND2 inst31(temp21,Pi[0],Cin);
  myOR2 inst32(C[1],Gi[0],temp21);
  carry_look_ahead_adder_4_bit inst1001(A[7:4],B[7:4],C[1],S[7:4],Pi[1],Gi[1]);

  // 4 bit adder for 8-11 bits
  wire temp22,temp41;
  myAND3 inst33(temp22,Pi[1],Pi[0],Cin);
  myAND2 inst50(temp41,Gi[0],Pi[1]);
  myOR3 inst34(C[2],Gi[1],temp41,temp22);
  carry_look_ahead_adder_4_bit inst1002(A[11:8],B[11:8],C[2],S[11:8],Pi[2],Gi[2]);

  // 4 bit adder for 12-15 bits
  wire temp23,temp42,temp43;
  myAND4 inst51(temp23,Pi[0],Pi[1],Pi[2],Cin);
  myAND3 inst35(temp42,Pi[1],Gi[0],Pi[2]);
  myAND2 inst52(temp43,Gi[1],Pi[2]);
  myOR4 inst36(C[3],Gi[2],temp23,temp42,temp43);
  carry_look_ahead_adder_4_bit inst1003(A[15:12],B[15:12],C[3],S[15:12],Pi[3],Gi[3]);

  // 16 bit of Generate and Propagate output 
  wire temp44,temp45,temp46;
  myAND4 inst55(temp44,Pi[3],Pi[2],Pi[1],Gi[0]);
  myAND3 inst56(temp45,Pi[3],Pi[2],Gi[1]);
  myAND2 inst57(temp46,Pi[3],Gi[2]);
  myOR4 inst53(G,Gi[3],temp44,temp45,temp46);
  myAND4 inst54(P,Pi[0],Pi[1],Pi[2],Pi[3]);

endmodule


//4 bit Carry Look Ahead Adder
module carry_look_ahead_adder_4_bit(A,B,Cin,S,P,G);

  input [3:0] A; // Input A
  input [3:0] B; // Input B
  input Cin; // Input  Carry
  output wire [3:0] S; // Sum output
  wire [3:0] C; // Carry output
  wire [3:0] Pi; // Intermediate Propagate
  wire [3:0] Gi; // Intermediate Generate
  output wire P; // Propagate output
  output wire G; // Generate output

  wire temp1,temp2,temp3,temp4,temp5,temp6,temp7,temp8,temp9,temp10; // Assign temporary wires
  assign C[0:0]={Cin};

  myAND2 inst1(Gi[0],A[0],B[0]);
  myAND2 inst2(Gi[1],A[1],B[1]);
  myAND2 inst3(Gi[2],A[2],B[2]);
  myAND2 inst4(Gi[3],A[3],B[3]);

  myXOR2 inst5(Pi[0],A[0],B[0]);
  myXOR2 inst6(Pi[1],A[1],B[1]);
  myXOR2 inst7(Pi[2],A[2],B[2]);
  myXOR2 inst8(Pi[3],A[3],B[3]);

  // For first bit carry
  myAND2 inst9(temp1,Pi[0],Cin);
  myOR2 inst10(C[1],Gi[0],temp1);
 
  // For second bit carry
  myAND3 inst11(temp6,Pi[0],Pi[1],Cin);
  myAND2 inst12(temp7,Pi[1],Gi[0]);
  myOR3 inst13(C[2],Gi[1],temp6,temp7);

  // For third bit carry
  myAND4 inst14(temp2,Pi[0],Pi[1],Pi[2],Cin);
  myAND3 inst15(temp3,Pi[1],Pi[2],Gi[0]);
  myAND2 inst16(temp4,Pi[2],Gi[1]);
  myOR4 inst17(C[3],Gi[2],temp2,temp3,temp4);
 
  // Four bit of Generate and Propagate output 
  myAND4 inst18(temp8,Pi[3],Pi[2],Pi[1],Gi[0]);
  myAND3 inst19(temp9,Pi[3],Pi[2],Gi[1]);
  myAND2 inst20(temp10,Pi[3],Gi[2]);
  myOR4 inst21(G,Gi[3],temp10,temp9,temp8);
  myAND4 inst22(P,Pi[0],Pi[1],Pi[2],Pi[3]);

  // Sum output
  myXOR2 inst23(S[0],C[0],Pi[0]);
  myXOR2 inst24(S[1],C[1],Pi[1]);
  myXOR2 inst25(S[2],C[2],Pi[2]);
  myXOR2 inst26(S[3],C[3],Pi[3]);

endmodule

////////////////////////////////////////////////////////
module myAND4 (F, A, B, C, D);
input A,B,C,D;
output wire F;

wire temp;
myAND3 inst89 (temp,A,B,C);
myAND2 inst88 (F, D, temp);

endmodule

////////////////////////////////////////////////////////

////////////////////////////////////////////////////////
module myOR4 (F, A, B, C, D);
input A,B,C,D;
output wire F;

wire temp;
myOR3 inst87 (temp,A,B,C);
myOR2 inst86 (F, temp, D);

endmodule


module myXOR2 ( F , A , B );
  input A,B;
  output wire F;
  wire temp1,temp2;
  myOR2 inst92(temp1,A,B);
  myOR2 inst91(temp2,~A,~B);
  myAND2 inst90(F,temp1,temp2);
 
endmodule

module myAND3 (F, A, B, C);
input A,B,C;
output wire F;

  wire temp;
  myAND2 inst93 (temp,A,B);
  myAND2 inst94 (F, C, temp);

endmodule


module myOR3 (F, A, B, C);
input A,B,C;
output wire F;

  wire temp;
  myOR2 inst96 (temp,A,B);
  myOR2 inst95 (F, temp, C);

endmodule



module myAND2 (F, A, B);
input A,B;
output wire F;

wire temp;
myNAND2 inst97 (temp,A,B);
myINV inst98 (F, temp);

endmodule



module myOR2 (F, A, B);
  input A,B;
  output wire F;

  wire temp;
  myNOR2 inst100 (temp,A,B);
  myINV inst99 (F, temp);

endmodule


module myNAND2 (F, A, B);
input A,B;
output wire F;

specify
   if ({A,B}==2'b00) (A,B *> F) =  3;
   if ({A,B}==2'b01) (A,B *> F) =  6;
   if ({A,B}==2'b10) (A,B *> F) =  6;
   if ({A,B}==2'b11) (A,B *> F) =  8;
endspecify

nand inst101 (F,A,B);

endmodule


module myNOR2 (F, A, B);
input A,B;
output wire F;

specify
   if ({A,B}==2'b00) (A,B *> F) =  10;
   if ({A,B}==2'b01) (A,B *> F) =  6;
   if ({A,B}==2'b10) (A,B *> F) =  6;
   if ({A,B}==2'b11) (A,B *> F) =  3;
endspecify

nor inst102 (F,A,B);

endmodule


module myINV (F, A);
input A;
output wire F;

specify
   if ({A}==1'b0) (A *> F) =  3;
   if ({A}==1'b1) (A *> F) =  3;
endspecify

not inst103 (F,A);

endmodule