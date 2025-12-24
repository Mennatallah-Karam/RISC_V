
module mux (

 input   wire    [31:0]        IN_0,
 input   wire    [31:0]        IN_1,
 input   wire                  SEL,
 output  wire    [31:0]        OUT 

 );

 
assign OUT = SEL ? IN_1 : IN_0 ;
 
 
endmodule
 
