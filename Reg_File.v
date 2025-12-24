module reg_file (
  input wire         clk,
  input wire         reset,
  input wire         WE3,
  input wire [4:0]   addr1,
  input wire [4:0]   addr2,
  input wire [4:0]   addr3,  
  input wire [31:0]  WD3,
  output wire [31:0]  RD1,
  output wire [31:0]  RD2 
);
 reg [31:0] register_file [0:31];
 integer i;
 
 assign  RD1  =  (addr1 != 0)? register_file[addr1]:0;
 assign  RD2  =  (addr2 != 0)? register_file[addr2]:0;

 always @(posedge clk or negedge reset) begin
    if (!reset) begin
        for(i = 0; i <32; i = i+1)
        register_file[i]=0;
    end
    else if (WE3 && addr3 != 0)
    register_file[addr3] <= WD3;
 
        
end

endmodule

