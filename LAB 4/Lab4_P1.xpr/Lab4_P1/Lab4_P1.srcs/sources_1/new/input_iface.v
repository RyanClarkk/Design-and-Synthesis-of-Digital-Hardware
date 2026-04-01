module input_iface(
input wire clk100Mhz,
input wire rst,
input wire btnU,
input wire btnD,
input wire btnR,
input wire btnL,
input wire sw_set15,
output wire add30_p,
output wire add120_p,
output wire add180_p,
output wire add300_p,
output wire set15_sync
);
wire dbU, dbD, dbR, dbL, dbS;

debouncer dU(.clk100Mhz(clk100Mhz), .rst(rst), .i_sig(btnU), .o_sig_debounced(dbU));
debouncer dD(.clk100Mhz(clk100Mhz), .rst(rst), .i_sig(btnD), .o_sig_debounced(dbD));
debouncer dR(.clk100Mhz(clk100Mhz), .rst(rst), .i_sig(btnR), .o_sig_debounced(dbR));
debouncer dL(.clk100Mhz(clk100Mhz), .rst(rst), .i_sig(btnL), .o_sig_debounced(dbL));
debouncer dS(.clk100Mhz(clk100Mhz), .rst(rst), .i_sig(sw_set15), .o_sig_debounced(dbS));

edge_detect eU(.clk100Mhz(clk100Mhz), .rst(rst), .din(dbU), .rise(add30_p));
edge_detect eD(.clk100Mhz(clk100Mhz), .rst(rst), .din(dbD), .rise(add120_p));
edge_detect eR(.clk100Mhz(clk100Mhz), .rst(rst), .din(dbR), .rise(add180_p));
edge_detect eL(.clk100Mhz(clk100Mhz), .rst(rst), .din(dbL), .rise(add300_p));

assign set15_sync = dbS;
endmodule
