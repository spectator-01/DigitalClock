module top();

wire clk;
wire [3:0]h1,h2,m1,m2,s1,s2;
wire [6:0]out_h1,out_h2,out_m1,out_m2,out_s1,out_s2;

clock centre(
    .clk(clk),
    .Qh1(h1),
    .Qh2(h2),
    .Qm1(m1),
    .Qm2(m2),
    .Qs1(s1),
    .Qs2(s2)
);

display_8421 hour_high(
    .in(h2),
    .out(out_h2)
);

display_8421 hour_low(
    .in(h1),
    out(out_h1)
);

display_8421 min_high(
    .in(m2),
    .out(out_m2)
);

display_8421 min_low(
    .in(m1),
    .out(out_m1)
);

display_8421 sec_high(
    .in(s2),
    .out(out_s2)
);

display_8421 sec_low(
    .in(s1),
    .out(out_s1)
);


endmodule
