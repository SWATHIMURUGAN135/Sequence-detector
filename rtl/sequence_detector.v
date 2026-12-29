`timescale 1ns/1ps
module sequence_detector(
  input clk,
  input reset_n,
  input din,
  output dout);
  reg[1:0]state;
  always@(posedge clk or negedge reset_n)
    begin
      if(!reset_n)
        state<=0;
      else
        begin
          case(state)
            0:state<=din?1:0;
            1:state<=din?2:0;
            2:state<=din?2:0;
            default:state<=0;
          endcase
        end
    end
  assign dout=(state==2)&&(din==0);
endmodule
