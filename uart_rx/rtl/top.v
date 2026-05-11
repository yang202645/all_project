module top(
input   wire        clk     ,
input   wire        rst_n   ,
input   wire        rx      ,
output  reg [3:0]   led     
);

wire    [7:0]   data   ;
wire            done_rx;


always@(posedge clk)
if(!rst_n)
    led <= 0;
else if(done_rx ==1)
    case (data)
        8'h01: led <= 4'b0001;
        8'h22: led <= 4'b0010;
        8'h33: led <= 4'b0100;
        8'h14: led <= 4'b1000;
        default: led <= 4'b1001;
    endcase
else    
    led <= led;

rx rx_u(
.clk     (clk    ),
.rst_n   (rst_n  ),
.rx      (rx     ),
.data    (data   ),
.done_rx (done_rx)
);



endmodule