'timescale 1ns/1ps
module sequence_detector_tb;
  reg clk;
  reg reset_n;
  reg din;
  wire dout;
  sequence_detector uut(
    .clk(clk),
    .reset_n(reset_n),
    .din(din),
    .dout(dout)
  );
  always #5 clk= ~clk;
  initial begin
    clk=0;
    reset_n=1;
    din=0;
    #10 reset_n=1;
    #10 din=1;
    #10 din=1;
    #10 din=0;
    #10 din = 1;
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 0;
    #10 $finish;
  end 
endmodule
