module tb;
  reg clk, rst;
  reg in_valid, in_ready;
  reg [7:0] din;
  wire [7:0]dout;
  
  pipe_reg dut(
    .clk(clk), .rst(rst), .in_valid(in_valid),
    .in_ready(in_ready), .din(din), .dout(dout)
  );
  
  initial begin
    clk = 1'b0;
  end
  
  always #5 clk <= ~clk; //clk frequency = 100MHz
  
  initial begin

    rst = 1;
    in_valid = 0;
    in_ready = 0;
    din = 7'b0000000;
    repeat(5) @(posedge clk);
    rst = 0;
    
    @(posedge clk);
    in_valid = 1;
    in_ready = 1;
    din = 7'b0000001;
    
    @(posedge clk);
    in_valid = 0;
    in_ready = 0;
    din = 7'b0000010;
    
    @(posedge clk);
    in_valid = 1;
    in_ready = 0;
    din = 7'b0000010;   
    
    @(posedge clk);
    in_valid = 1;
    in_ready = 1;
    din = 7'b0000010;  
    
    #5;
    $finish();
    
  end
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
  end
  
endmodule