module RISC_V (
    input wire clk,
    input wire reset
);

    // PC wires
    wire [31:0] PC;
    wire [31:0] PCNext;
    wire PCSrc;

    // Instruction memory wires
    wire [31:0] Instr;

    // Register file wires
    wire [4:0] rs1 = Instr[19:15];
    wire [4:0] rs2 = Instr[24:20];
    wire [4:0] rd  = Instr[11:7];
    wire [31:0] RD1;
    wire [31:0] RD2, WD3;

    // Immediate wires
    wire [1:0] ImmSrc;
    wire [31:0] ImmExt;

    // ALU wires
    wire [2:0] ALUControl;
    wire ALUSrc;
    wire [31:0] SrcB;
    wire [31:0] ALUResult;
    wire ZeroFlag, SignFlag;

    // Data memory wires
    wire MemWrite, ResultSrc;
    wire [31:0] ReadData;

    // Control unit wires
    wire RegWrite;

    // Output signal for debugging
    assign debug_out = RD1;

    // --- Program Counter ---
    Program_Counter PC_reg (
        .clk(clk),
        .reset(reset),
        .load(1'b1),
        .PCNext(PCNext),
        .PC_out(PC)
    );

    // --- Instruction Memory ---
    inst_mem Instruction_Memory (
        .A(PC),
        .RD(Instr)
    );

    // --- Register File ---
    reg_file Register_File (
        .clk(clk),
        .reset(reset),
        .WE3(RegWrite),
        .addr1(rs1),
        .addr2(rs2),
        .addr3(rd),
        .WD3(WD3),
        .RD1(RD1),
        .RD2(RD2)
    );

    // --- Sign Extend ---
    sign_extend SignExt (
        .ImmSrc(ImmSrc),
        .Instr(Instr),
        .ImmExt(ImmExt)
    );

    // --- ALU Source Mux ---
    mux ALUSrcMux (
        .IN_0(RD2),
        .IN_1(ImmExt),
        .SEL(ALUSrc),
        .OUT(SrcB)
    );

    // --- ALU ---
    ALU ALU_main (
        .A(RD1),
        .B(SrcB),
        .ALUControl(ALUControl),
        .ALUResult(ALUResult),
        .Zero(ZeroFlag),
        .Sign(SignFlag)
    );

    // --- Data Memory ---
    Data_mem DataMemory (
        .clk(clk),
        .reset(reset),
        .WE(MemWrite),
        .addr(ALUResult),
        .WD(RD2),
        .RD(ReadData)
    );

    // --- Writeback Mux ---
    mux ResultMux (
        .IN_0(ALUResult),
        .IN_1(ReadData),
        .SEL(ResultSrc),
        .OUT(WD3)
    );

    // --- PC Next ---
    PCNext_Calc PCLogic (
        .PC(PC),
        .ImmExt(ImmExt),
        .PCSrc(PCSrc),
        .PCNext(PCNext)
    );

    // --- Control Unit ---
    ctrl_unit ControlUnit (
        .funct3(Instr[14:12]),
        .funct7(Instr[30]),
        .ZeroFlag(ZeroFlag),
        .SignFlag(SignFlag),
        .opcode(Instr[6:0]),
        .ResultSrc(ResultSrc),
        .PCSrc(PCSrc),
        .MemWrite(MemWrite),
        .ImmSrc(ImmSrc),
        .ALUSrc(ALUSrc),
        .RegWrite(RegWrite),
        .ALUControl(ALUControl)
    );

endmodule
