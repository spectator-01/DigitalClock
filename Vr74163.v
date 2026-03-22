module Vr74x163
( clk,clr_l,ld_l,enp,ent, D ,Q , RCO ); 
input clk,clr_l,ld_l,enp,ent;
input [3:0] D ;
output [3:0] Q ;
output RCO ; 
reg [3:0] q =0;
assignQ = q ; 
assign RCO = q [3]& q [2]& q [1]& q [ O ]& ENT 
always @( posedge CLK ) 
    begin 
        if ( CLR L ==0) q <=0 ;
        else if ( LD L ==0) q <= D ;
        else if ( ENP ==1&& ENT ==1) q <= q +1 ;
        else q <= q ;
    end 
endmodule