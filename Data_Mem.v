module Data_mem #(
    parameter depth = 64,  
    parameter width = 32
) (
    input clk,
    input reset,                
    input WE,
    input [width-1:0] addr,
    input [width-1:0] WD,
    output [width-1:0] RD
);

    reg [width-1:0] mem [0:depth-1];
    integer i;

    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            for (i = 0; i < depth; i = i + 1)
                mem[i] <= 0;                  
        end else if (WE) begin
            mem[addr[31:2]] <= WD;            
        end
    end

    assign RD = mem[addr[31:2]];               

endmodule
