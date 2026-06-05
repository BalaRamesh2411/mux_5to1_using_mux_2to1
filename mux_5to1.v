`include"mux_2to1.v"
module mux_5to1(i,s,y);
input [4:0]i;
input [2:0]s;
output y;

wire n1,n2,n3;

mux_2to1 u0(.i(i[1:0]),.s(s[0]),.y(n1));
mux_2to1 u1(.i(i[3:2]),.s(s[0]),.y(n2));
mux_2to1 u2(.i({n1,n2}),.s(s[1]),.y(n3));
mux_2to1 u3(.i({i[4],n3}),.s(s[2]),.y(y));

endmodule
