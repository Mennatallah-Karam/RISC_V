module inst_mem (
    input  [31:0] A,   
    output [31:0] RD       
);

    reg [31:0] rom [0:63];

    assign RD = rom[A[31:2]];

    initial begin
        $readmemh("program.txt", rom); 
    end

endmodule

