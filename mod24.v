module mod10(clk,enp,Q1,Q2)
input clk,enp;
output [3:0] Q1,Q2;

wire en=0;
wire ld;

mod10 formod24(
    .clk(clk),
    .enp(enp),
    .ld_l(ld),
    .Q(Q1)
);

U4 $and(en,Q1[0],Q1[1]);
U5 $nand(ld,Q2[1],en);

mod6 formod24(
    .clk(clk),
    .enp(en),
    .ld_l(ld),
    .Q(Q2)
);

endmodule