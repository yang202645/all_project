`timescale 1ns/1ps
module tb();
reg        clk  ;
reg        rst_n;
reg        rx   ;
wire [3:0]   led;

localparam   sysclk = 50_000_000;
localparam   bps    = 9600;
localparam   delay_max =sysclk/bps - 1;
parameter    delay  = delay_max*20;

initial begin
clk = 0;
rst_n = 0;
rx = 1;
#200
rst_n   =1; 
#200
rx =0 ;//起始位
#delay
rx = 1;
#delay 
rx = 0;
#delay
rx = 0;
#delay 
rx = 0;
#delay
rx = 0;
#delay 
rx = 0;
#delay
rx = 0;
#delay 
rx = 0;//8
#delay
rx = 1;//停止位
#delay 
/*************/
rx =0 ;//起始位
#delay
rx = 0;
#delay 
rx = 1;
#delay
rx = 0;
#delay 
rx = 0;
#delay
rx = 0;
#delay 
rx = 1;
#delay
rx = 0;
#delay 
rx = 0;//8
#delay
rx = 1;//停止位
#delay ;








end

always #10 clk = ~clk;




top top_u(
.clk     (clk  ),
.rst_n   (rst_n),
.rx      (rx   ),
.led     (led  )
);







endmodule