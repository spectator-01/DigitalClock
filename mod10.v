module mod10(clk,ld_l,enp,Q)
input clk,enp,ld_l;
output [3:0]Q;

wire clr_l=0;
wire ent=1;
wire [3:0]D=0;
wire c;
wire ld;

U1 $nand(c,Q[0],Q[3]);
U2 $and(ld,c,ld_l);

Vr74163 formod10(
    .clk(clk),
    .clr_l(clr_l),
    .ld_l(ld),
    .enp(enp),
    .ent(ent),
    .D(D),
    .Q(Q),
    .RCO(RCO)
);

endmodule