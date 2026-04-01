`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Updated MIPS core for Lab 5
// - MULT16 instruction (funct = 6'b100001)
// - Exposes register $1 value up to top level
// - Supports HALT by freezing the PC (no new instructions fetched)
//////////////////////////////////////////////////////////////////////////////////

module top(
    input        clk,
    input        reset,
    input        halt,              // NEW: halt control
    output [31:0] writedata,
    output [31:0] dataadr,
    output        memwrite,
    output [31:0] r1_value          // NEW: full 32-bit value of $1
);

  wire [31:0] pc, instr, readdata;

  // instantiate processor and memories
  mips mips_core(
      .clk(clk),
      .reset(reset),
      .halt(halt),                  // NEW
      .pc(pc),
      .instr(instr),
      .memwrite(memwrite),
      .aluout(dataadr),
      .writedata(writedata),
      .readdata(readdata),
      .r1_value(r1_value)           // NEW
  );

  imem imem_inst(pc[7:2], instr);
  dmem dmem_inst(clk, memwrite, dataadr, writedata, readdata);
endmodule


// ---------------- DATA MEMORY ----------------
module dmem(
    input        clk,
    input        we,
    input  [31:0] a,
    input  [31:0] wd,
    output [31:0] rd
);
  reg [31:0] RAM[63:0];

  assign rd = RAM[a[31:2]]; // word aligned

  always @(posedge clk)
    if (we)
      RAM[a[31:2]] <= wd;
endmodule


// ---------------- INSTRUCTION MEMORY ----------------
module imem(
    input   [5:0]  a,
    output  [31:0] rd
);
  reg [31:0] RAM[63:0];

  initial begin
    // For both parts, the program comes from program.hex.txt
    // Part 1: MULT16 test program
    // Part 2: LED rotation program
    $readmemh("program_hex", RAM);
  end

  assign rd = RAM[a];
endmodule


// ---------------- TOP MIPS CORE ----------------
module mips(
    input         clk,
    input         reset,
    input         halt,                 // NEW
    output [31:0] pc,
    input  [31:0] instr,
    output        memwrite,
    output [31:0] aluout,
    output [31:0] writedata,
    input  [31:0] readdata,
    output [31:0] r1_value              // NEW
);
  wire       memtoreg, alusrc, regdst;
  wire       regwrite, jump, pcsrc, zero;
  wire [2:0] alucontrol;

  controller c(
      .op(instr[31:26]),
      .funct(instr[5:0]),
      .zero(zero),
      .memtoreg(memtoreg),
      .memwrite(memwrite),
      .pcsrc(pcsrc),
      .alusrc(alusrc),
      .regdst(regdst),
      .regwrite(regwrite),
      .jump(jump),
      .alucontrol(alucontrol)
  );

  datapath dp(
      .clk(clk),
      .reset(reset),
      .halt(halt),                    // NEW
      .memtoreg(memtoreg),
      .pcsrc(pcsrc),
      .alusrc(alusrc),
      .regdst(regdst),
      .regwrite(regwrite),
      .jump(jump),
      .alucontrol(alucontrol),
      .zero(zero),
      .pc(pc),
      .instr(instr),
      .aluout(aluout),
      .writedata(writedata),
      .readdata(readdata),
      .r1_value(r1_value)             // NEW
  );
endmodule


// ---------------- CONTROLLER ----------------
module controller(
    input  [5:0] op,
    input  [5:0] funct,
    input        zero,
    output       memtoreg,
    output       memwrite,
    output       pcsrc,
    output       alusrc,
    output       regdst,
    output       regwrite,
    output       jump,
    output [2:0] alucontrol
);
  wire [1:0] aluop;
  wire       branch;

  maindec md(
      .op(op),
      .memtoreg(memtoreg),
      .memwrite(memwrite),
      .branch(branch),
      .alusrc(alusrc),
      .regdst(regdst),
      .regwrite(regwrite),
      .jump(jump),
      .aluop(aluop)
  );

  aludec ad(
      .funct(funct),
      .aluop(aluop),
      .alucontrol(alucontrol)
  );

  assign pcsrc = branch & zero;
endmodule


// Main decoder (opcode)
module maindec(
    input  [5:0] op,
    output       memtoreg,
    output       memwrite,
    output       branch,
    output       alusrc,
    output       regdst,
    output       regwrite,
    output       jump,
    output [1:0] aluop
);
  reg [8:0] controls;

  assign {
    regwrite, regdst, alusrc, branch,
    memwrite, memtoreg, jump, aluop
  } = controls;

  always @(*) begin
    case (op)
      6'b000000: controls = 9'b110000010; // RTYPE
      6'b100011: controls = 9'b101001000; // LW
      6'b101011: controls = 9'b001010000; // SW
      6'b000100: controls = 9'b000100001; // BEQ
      6'b001000: controls = 9'b101000000; // ADDI
      6'b000010: controls = 9'b000000100; // J
      default:   controls = 9'bxxxxxxxxx; // illegal op
    endcase
  end
endmodule


// ALU decoder (funct)
module aludec(
    input  [5:0] funct,
    input  [1:0] aluop,
    output reg [2:0] alucontrol
);
  always @(*) begin
    case (aluop)
      2'b00: alucontrol = 3'b010;   // add (for lw/sw/addi)
      2'b01: alucontrol = 3'b110;   // sub (for beq)
      default: begin                // R-type
        case (funct)
          6'b100000: alucontrol = 3'b010; // add
          6'b100010: alucontrol = 3'b110; // sub
          6'b100100: alucontrol = 3'b000; // and
          6'b100101: alucontrol = 3'b001; // or
          6'b101010: alucontrol = 3'b111; // slt
          6'b100001: alucontrol = 3'b011; // MULT16 (NEW)
          default:   alucontrol = 3'bxxx; // unknown
        endcase
      end
    endcase
  end
endmodule


// ---------------- DATAPATH ----------------
module datapath(
    input         clk,
    input         reset,
    input         halt,            // NEW: freeze PC when 1
    input         memtoreg,
    input         pcsrc,
    input         alusrc,
    input         regdst,
    input         regwrite,
    input         jump,
    input  [2:0]  alucontrol,
    output        zero,
    output [31:0] pc,
    input  [31:0] instr,
    output [31:0] aluout,
    output [31:0] writedata,
    input  [31:0] readdata,
    output [31:0] r1_value         // NEW: value of $1
);
  wire [4:0]  writereg;
  wire [31:0] pcnext, pcnextbr, pcplus4, pcbranch;
  wire [31:0] signimm, signimmsh;
  wire [31:0] srca, srcb;
  wire [31:0] result;
  wire [31:0] pcnext_halted;

  // next-PC logic
  adder pcadd1(pc, 32'b100, pcplus4);
  signext se(instr[15:0], signimm);
  sl2     immsh(signimm, signimmsh);
  adder   pcadd2(pcplus4, signimmsh, pcbranch);
  mux2 #(32) pcbrmux(pcplus4, pcbranch, pcsrc, pcnextbr);
  mux2 #(32) pcmux(pcnextbr,
                   {pcplus4[31:28], instr[25:0], 2'b00},
                   jump, pcnext);

  // HALT: keep PC constant when halt=1
  assign pcnext_halted = halt ? pc : pcnext;

  flopr #(32) pcreg(clk, reset, pcnext_halted, pc);

  // register file
  regfile rf(
      .clk(clk),
      .we3(regwrite),
      .ra1(instr[25:21]),
      .ra2(instr[20:16]),
      .wa3(writereg),
      .wd3(result),
      .rd1(srca),
      .rd2(writedata),
      .r1(r1_value)           // NEW
  );

  mux2 #(5)  wrmux(instr[20:16], instr[15:11], regdst, writereg);
  mux2 #(32) resmux(aluout, readdata, memtoreg, result);

  // ALU input selection
  mux2 #(32) srcbmux(writedata, signimm, alusrc, srcb);

  // ALU
  alu alu_unit(srca, srcb, alucontrol, aluout, zero);
endmodule


// ---------------- REGISTER FILE ----------------
module regfile(
    input         clk,
    input         we3,
    input  [4:0]  ra1,
    input  [4:0]  ra2,
    input  [4:0]  wa3,
    input  [31:0] wd3,
    output [31:0] rd1,
    output [31:0] rd2,
    output [31:0] r1      // NEW: direct view of $1
);
  reg [31:0] rf[31:0];

  always @(posedge clk)
    if (we3)
      rf[wa3] <= wd3;

  assign rd1 = (ra1 != 0) ? rf[ra1] : 32'b0;
  assign rd2 = (ra2 != 0) ? rf[ra2] : 32'b0;
  assign r1  = rf[1];              // expose register $1
endmodule


// ---------------- SMALL UTILITY MODULES ----------------
module adder(
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] y
);
  assign y = a + b;
endmodule

module sl2(
    input  [31:0] a,
    output [31:0] y
);
  assign y = {a[29:0], 2'b00};
endmodule

module signext(
    input  [15:0] a,
    output [31:0] y
);
  assign y = {{16{a[15]}}, a};
endmodule

module flopr #(
    parameter WIDTH = 8
)(
    input                   clk,
    input                   reset,
    input      [WIDTH-1:0]  d,
    output reg [WIDTH-1:0]  q
);
  always @(posedge clk) begin
    if (reset)
      q <= {WIDTH{1'b0}};
    else
      q <= d;
  end
endmodule

module mux2 #(
    parameter WIDTH = 8
)(
    input  [WIDTH-1:0] d0,
    input  [WIDTH-1:0] d1,
    input              s,
    output [WIDTH-1:0] y
);
  assign y = s ? d1 : d0;
endmodule


// ---------------- ALU (with MULT16) ----------------
module alu(
    input  [31:0] a,
    input  [31:0] b,
    input  [2:0]  alucontrol,
    output reg [31:0] result,
    output       zero
);
  wire [31:0] condinvb, sum;
  wire [15:0] a16 = a[15:0];
  wire [15:0] b16 = b[15:0];
  wire [31:0] mult16 = a16 * b16;

  assign condinvb = alucontrol[2] ? ~b : b;
  assign sum      = a + condinvb + alucontrol[2];

  always @(*) begin
    case (alucontrol)
      3'b000: result = a & b;       // and
      3'b001: result = a | b;       // or
      3'b010: result = sum;         // add
      3'b110: result = sum;         // sub
      3'b111: result = sum[31];     // slt
      3'b011: result = mult16;      // MULT16
      default: result = 32'b0;
    endcase
  end

  assign zero = (result == 32'b0);
endmodule


