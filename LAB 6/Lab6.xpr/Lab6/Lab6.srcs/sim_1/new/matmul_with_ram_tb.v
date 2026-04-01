`timescale 1ns/1ns

module matmul_tb;

    reg clk;
    reg resetn;
    reg pe_resetn;
    reg start;
    reg clear_done;

    // DUT instance
    wire [31:0] bram_rdata;
    reg  [31:0] bram_wdata;
    reg  [9:0]  bram_addr_a_ext, bram_addr_b_ext, bram_addr_c_ext;
    reg  [3:0]  bram_we_a_ext,   bram_we_b_ext,   bram_we_c_ext;
    reg  [1:0]  mem_sel;

    matrix_multiplication u_matmul(
        .clk(clk), 
        .resetn(resetn), 
        .pe_resetn(pe_resetn),
        .address_mat_a(10'd0),
        .address_mat_b(10'd0),
        .address_mat_c(10'd0),
        .address_stride_a(8'd1),
        .address_stride_b(8'd1),
        .address_stride_c(8'd1),
        .validity_mask_a_rows(4'b1111),
        .validity_mask_a_cols_b_rows(4'b1111),
        .validity_mask_b_cols(4'b1111),
        .bram_addr_a_ext(bram_addr_a_ext), 
        .bram_we_a_ext(bram_we_a_ext),
        .bram_addr_b_ext(bram_addr_b_ext),
        .bram_we_b_ext(bram_we_b_ext),
        .bram_addr_c_ext(bram_addr_c_ext),
        .bram_we_c_ext(bram_we_c_ext),
        .start_reg(start),
        .clear_done_reg(clear_done),
        .bram_wdata(bram_wdata),
        .bram_rdata(bram_rdata),
        .mem_sel(mem_sel)
    );

    // Clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;   // 100 MHz
    end

    // Reset & default control
    initial begin
        resetn      = 0;
        pe_resetn   = 0;
        clear_done  = 0;
        start       = 0;
        mem_sel     = 2'b00;
        bram_we_a_ext = 4'b0000;
        bram_we_b_ext = 4'b0000;
        bram_we_c_ext = 4'b0000;
        bram_addr_a_ext = 10'd0;
        bram_addr_b_ext = 10'd0;
        bram_addr_c_ext = 10'd0;
        bram_wdata      = 32'd0;

        #55;
        resetn    = 1;
        pe_resetn = 1;
    end

    // Drive start/clear_done
    initial begin
        start = 0;
        @(posedge resetn);
        #60;
        start = 1;
        @(posedge u_matmul.u_matmul_4x4.done_mat_mul);
        start = 0;
        clear_done = 1;
        #200;
        $finish;
    end

    integer i;

    // ---------- SIMPLE TEST: all 1's ----------
    // A and B are 4x4, all entries = 1
    initial begin
        for (i=0; i<4; i = i + 1) begin
            u_matmul.matrix_A.ram[i] = {8'h01, 8'h01, 8'h01, 8'h01};
            u_matmul.matrix_B.ram[i] = {8'h01, 8'h01, 8'h01, 8'h01};
        end
    end


endmodule


