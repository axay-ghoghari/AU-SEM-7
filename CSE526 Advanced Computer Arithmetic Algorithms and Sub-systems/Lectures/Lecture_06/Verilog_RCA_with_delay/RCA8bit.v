module eightbitRCA(A, B, Cin, S, Cout);
input [7:0] A, B;
input Cin;
output wire [7:0] S;
output wire Cout;

wire [6:0] Couttemp;
oneFA inst0(A[0], B[0], Cin, S[0], Couttemp[0]);
oneFA inst1(A[1], B[1], Couttemp[0], S[1], Couttemp[1]);
oneFA inst2(A[2], B[2], Couttemp[1], S[2], Couttemp[2]);
oneFA inst3(A[3], B[3], Couttemp[2], S[3], Couttemp[3]);
oneFA inst4(A[4], B[4], Couttemp[3], S[4], Couttemp[4]);
oneFA inst5(A[5], B[5], Couttemp[4], S[5], Couttemp[5]);
oneFA inst6(A[6], B[6], Couttemp[5], S[6], Couttemp[6]);
oneFA inst7(A[7], B[7], Couttemp[6], S[7], Cout);


endmodule
////////////////////////////////////////////



////////////////////////////////
module oneFA(A, B, Cin, S, Cout);
input A, B, Cin;
output wire S, Cout;

wire Abar, Bbar, Cinbar;

myINV inst1 (Abar, A);
myINV inst2 (Bbar, B);
myINV inst3 (Cinbar, Cin);
myAND3 inst4 (temp1,Cinbar, Bbar, A);
myAND3 inst5 (temp2,Cinbar, B, Abar);
myAND3 inst6 (temp3,Cin, Bbar, Abar);
myAND3 inst7 (temp4,Cin, B, A);
myOR4 inst8 (S, temp1, temp2, temp3, temp4);

myAND3 inst9 (temp6,Cinbar, B, A);
myAND3 inst10 (temp7,Cin, Bbar, A);
myAND3 inst11 (temp8,Cin, B, Abar);
myAND3 inst12 (temp9,Cin, B, A);
myOR4 inst13 (Cout, temp6, temp7, temp8, temp9);

endmodule

////////////////////////////////



