module tb;
  reg clk = 0;
  reg reset = 1;
  
  RISC_V_SingleCycle dut (.clk(clk), .reset(reset));

  always #5 clk = ~clk; 

  initial begin
    $dumpfile("wave.vcd"); $dumpvars;
    #10 reset = 0;
    #1000 $stop;
  end
endmodule
