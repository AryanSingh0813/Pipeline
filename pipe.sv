`timescale 1ns/1ps
module pipe_reg(
  input clk, rst,
  input in_valid, in_ready,
  input [7:0]din,
  output reg [7:0]dout
);
  always@(posedge clk or posedge rst)begin
    if(rst)begin
      dout <= 'b0;
    end
    else begin
      if(in_valid)begin
        if(in_ready)dout <= din;
      end
    end
  end
  
endmodule