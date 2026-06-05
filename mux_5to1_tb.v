`include "mux_5to1.v"
module tb;
reg [4:0]i;
reg[2:0]s;
wire y;

mux_5to1  dut (.i(i),.s(s),.y(y));
 initial begin 
 $display("start simulation");
  $monitor("time=%0t i=%b s=%b  y=%b",
              $time,i,s,y);

     repeat (20) begin
      {i,s} = $random ;
      #3;
    end
  end
endmodule

