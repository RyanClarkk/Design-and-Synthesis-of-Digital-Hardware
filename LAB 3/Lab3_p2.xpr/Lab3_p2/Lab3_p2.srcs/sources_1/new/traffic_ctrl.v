`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2025 11:50:04 AM
// Design Name: 
// Module Name: traffic_ctrl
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


module traffic_ctrl #(
    parameter integer CLK_FREQ_HZ = 100_000_000,
    parameter integer TICK_HZ     = 2
)(
    input  clk,
    input  reset,
    input  maint,
    output reg Ga, Ya, Ra,
    output reg Gb, Yb, Rb,
    output reg Gw, Rw
);
    localparam integer DIVISOR = CLK_FREQ_HZ / TICK_HZ;
    reg [31:0] div_cnt = 0;
    reg tick = 0;

    always @(posedge clk) begin
        if (reset) begin
            div_cnt <= 0; tick <= 1'b0;
        end else if (div_cnt == DIVISOR-1) begin
            div_cnt <= 0; tick <= 1'b1;
        end else begin
            div_cnt <= div_cnt + 1; tick <= 1'b0;
        end
    end

    reg tick_phase = 0;
    reg one_hz = 0;
    always @(posedge clk) begin
        if (reset) begin
            tick_phase <= 0; one_hz <= 0;
        end else if (tick) begin
            tick_phase <= ~tick_phase;
            if (tick_phase) one_hz <= ~one_hz;
        end
    end

    localparam [2:0]
        S_A_G   = 3'd0,  // Ga Rb Rw
        S_A_Y   = 3'd1,  // Ya Rb Rw
        S_B_G   = 3'd2,  // Ra Gb Rw
        S_B_Y   = 3'd3,  // Ra Yb Rw
        S_W_G   = 3'd4,  // Ra Rb Gw
        S_W_RFL = 3'd5,  // Ra Rb Rw (flash 2s @2Hz)
        S_W_RS  = 3'd6;  // Ra Rb Rw (solid 9s)

    reg [2:0] state = S_A_G;
    integer ticks_left = 0;

    localparam integer T_1S = 2;
    localparam integer T_2S = 4;
    localparam integer T_3S = 6;
    localparam integer T_8S = 16;
    localparam integer T_9S = 18;

    task set_all;
        input gA,yA,rA,gB,yB,rB,gW,rW;
        begin
            Ga=gA; Ya=yA; Ra=rA; Gb=gB; Yb=yB; Rb=rB; Gw=gW; Rw=rW;
        end
    endtask

    always @(posedge clk) begin
        if (reset) begin
            state <= S_A_G; ticks_left <= T_3S;
        end else if (maint) begin
            set_all(0,0, one_hz,  0,0, one_hz,  0, one_hz);
        end else begin
            case (state)
                S_A_G:   set_all(1,0,0,  0,0,1,  0,1);
                S_A_Y:   set_all(0,1,0,  0,0,1,  0,1);
                S_B_G:   set_all(0,0,1,  1,0,0,  0,1);
                S_B_Y:   set_all(0,0,1,  0,1,0,  0,1);
                S_W_G:   set_all(0,0,1,  0,0,1,  1,0);
                S_W_RFL: set_all(0,0,1,  0,0,1,  0, one_hz);
                S_W_RS:  set_all(1,0,0,  0,0,1,  0,1);
                default: set_all(1,0,0,  0,0,1,  0,1);
            endcase

            if (tick) begin
                if (ticks_left > 0) begin
                    ticks_left <= ticks_left - 1;
                end else begin
                    case (state)
                        S_A_G:   begin state<=S_A_Y;   ticks_left<=T_2S-1; end
                        S_A_Y:   begin state<=S_B_G;   ticks_left<=T_3S-1; end
                        S_B_G:   begin state<=S_B_Y;   ticks_left<=T_1S-1; end
                        S_B_Y:   begin state<=S_W_G;   ticks_left<=T_2S-1; end
                        S_W_G:   begin state<=S_W_RFL; ticks_left<=T_2S-1; end
                        S_W_RFL: begin state<=S_W_RS;  ticks_left<=T_9S-1; end
                        S_W_RS:  begin state<=S_A_G;   ticks_left<=T_3S-1; end
                        default: begin state<=S_A_G;   ticks_left<=T_3S-1; end
                    endcase
                end
            end
        end
    end
endmodule


