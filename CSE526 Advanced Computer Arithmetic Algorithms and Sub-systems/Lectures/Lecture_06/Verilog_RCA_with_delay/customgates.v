////////////////////////////////////////////////////////
module myAND4 (F, A, B, C, D);
input A,B,C,D;
output wire F;

wire temp;
myAND3 inst1 (temp,A,B,C);
myAND2 inst2 (F, D, temp);

endmodule

////////////////////////////////////////////////////////

////////////////////////////////////////////////////////
module myOR4 (F, A, B, C, D);
input A,B,C,D;
output wire F;

wire temp;
myOR3 inst1 (temp,A,B,C);
myOR2 inst2 (F, temp, D);

endmodule




////////////////////////////////////////////////////////


////////////////////////////////////////////////////////
module myAND3 (F, A, B, C);
input A,B,C;
output wire F;

wire temp;
myAND2 inst1 (temp,A,B);
myAND2 inst2 (F, C, temp);

endmodule

////////////////////////////////////////////////////////

////////////////////////////////////////////////////////
module myOR3 (F, A, B, C);
input A,B,C;
output wire F;

wire temp;
myOR2 inst1 (temp,A,B);
myOR2 inst2 (F, temp, C);

endmodule




////////////////////////////////////////////////////////
module myAND2 (F, A, B);
input A,B;
output wire F;

wire temp;
myNAND2 inst1 (temp,A,B);
myINV inst2 (F, temp);

endmodule

////////////////////////////////////////////////////////

////////////////////////////////////////////////////////
module myOR2 (F, A, B);
input A,B;
output wire F;

wire temp;
myNOR2 inst1 (temp,A,B);
myINV inst2 (F, temp);

endmodule

////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
module myNAND2 (F, A, B);
input A,B;
output wire F;

specify
   if ({A,B}==2'b00) (A,B *> F) =  3; //can cause rise
   if ({A,B}==2'b01) (A,B *> F) =  6; //can cause rise
   if ({A,B}==2'b10) (A,B *> F) =  6; //can cause rise
   if ({A,B}==2'b11) (A,B *> F) =  8; //can cause fall
endspecify

nand inst1 (F,A,B);

endmodule

////////////////////////////////////////////////////////
module myNOR2 (F, A, B);
input A,B;
output wire F;

specify
   if ({A,B}==2'b00) (A,B *> F) =  10; //can cause rise
   if ({A,B}==2'b01) (A,B *> F) =  6; //can cause fall
   if ({A,B}==2'b10) (A,B *> F) =  6; //can cause fall
   if ({A,B}==2'b11) (A,B *> F) =  3; //can cause fall
endspecify

nor inst1 (F,A,B);

endmodule

////////////////////////////////////////////////////////
module myINV (F, A);
input A;
output wire F;

specify
   if ({A}==1'b0) (A *> F) =  3; //can cause rise
   if ({A}==1'b1) (A *> F) =  3; //can cause fall
endspecify

not inst1 (F,A);

endmodule