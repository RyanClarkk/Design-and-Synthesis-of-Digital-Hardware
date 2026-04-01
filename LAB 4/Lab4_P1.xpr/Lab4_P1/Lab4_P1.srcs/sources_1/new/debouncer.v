module debouncer (clk100Mhz, rst, i_sig, o_sig_debounced);
input clk100Mhz;
input rst;
input i_sig;
output o_sig_debounced;
reg isig_rg, isig_sync_rg;
reg sig_rg, sig_d_rg, sig_debounced_rg;
reg [3:0] counter_rg;
always @(posedge clk100Mhz) begin
if (rst) begin
sig_rg <= 0; sig_d_rg <= 0; sig_debounced_rg <= 0; counter_rg <= 1;
end else begin
sig_rg <= isig_sync_rg;
sig_d_rg <= sig_rg;
counter_rg <= (sig_d_rg == sig_rg) ? counter_rg + 1 : 1;
if (counter_rg[3]) begin
sig_debounced_rg <= sig_d_rg;
end
end
end
always @(posedge clk100Mhz) begin
if (rst) begin
isig_rg <= 0; isig_sync_rg <= 0;
end else begin
isig_rg <= i_sig;
isig_sync_rg <= isig_rg;
end
end
assign o_sig_debounced = sig_debounced_rg;
endmodule