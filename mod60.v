module mod10(clk,enp,Q1,Q2)
input clk,enp;
output [3:0] Q1,Q2;

wire en=0;
wire ld_l=1;

mod10 formod60(
    .clk(clk),
    .enp(enp),
    .ld_l(ld_l),
    .Q(Q1)
);

U3 $and(en,Q1[0],Q1[3]);

mod6 formod60(
    .clk(clk),
    .enp(en),
    .ld_l(ld_l),
    .Q(Q2)
);

endmodule