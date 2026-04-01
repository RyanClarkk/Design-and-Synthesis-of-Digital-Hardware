`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 07:03:03 PM
// Design Name: 
// Module Name: output_display
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module output_display(
input wire clk100Mhz,
input wire rst,
input wire [9:0] time_bin,
input wire expired,
input wire flash_half,
output wire [7:0] an,
output wire [6:0] seg,
output wire dp
);
wire [3:0] hund,tens,ones;
wire [6:0] seg_h,seg_t,seg_o,seg_zero;
reg [6:0] d3,d2,d1,d0;
bin2bcd_dd u_b2b(.bin(time_bin), .hund(hund), .tens(tens), .ones(ones));
bcd_to_7seg u_h(.bcd(hund), .seg(seg_h));
bcd_to_7seg u_t(.bcd(tens), .seg(seg_t));
bcd_to_7seg u_o(.bcd(ones), .seg(seg_o));
bcd_to_7seg u_z(.bcd(4'd0), .seg(seg_zero));

always @* begin
if (expired) begin
if (flash_half) begin d3=seg_zero; d2=seg_zero; d1=seg_zero; d0=seg_zero; end
else begin d3=7'b1111111; d2=7'b1111111; d1=7'b1111111; d0=7'b1111111; end
end else begin
d3 = 7'b1111111;
d2 = seg_h;
d1 = seg_t;
d0 = seg_o;
end
end

wire [7:0] an_w;
wire [6:0] seg_w;
mux_7seg u_mux(
.clk100Mhz(clk100Mhz), .rst(rst),
.seg3(d3), .seg2(d2), .seg1(d1), .seg0(d0),
.an(an_w), .seg(seg_w), .dp(dp)
);

assign an = {4'b1111, an_w[3:0]};
assign seg = seg_w;
endmodule