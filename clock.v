module(clk,Qh1,Qh2,Qm1,Qh2,Qs1,Qs2);
input clk;
output [3:0] Qh1,Qh2,Qm1,Qm2,Qs1,Qs2;

wire en=1;
wire enm,enh;

mod60 assec(
    .clk(clk),
    .enp(en),
    .Q1(Qs1),
    .Q2(Qs2)
);

U6 $and(enm,Qs2[0],Qs2[2]);

mod60 asmin(
    .clk(clk),
    .enp(),
    .Q1(Qm1),
    .Q2(Qm2)
);

U7 $and(enh,Qm2[0],Qm[2]);

mod24 ashour(
    .clk(clk),
    .enp(),
    .Q1(Qh1),
    .Q2(Qh2)
)

endmodule