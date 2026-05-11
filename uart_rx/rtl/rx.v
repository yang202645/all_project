/****接收数据**********/

module rx(
input   wire            clk     ,
input   wire            rst_n   ,
input   wire            rx      ,
output  wire    [7:0]   data    ,
output  wire            done_rx
);
parameter   sysclk = 50_000_000;
parameter   bps    = 9600;

parameter   delay_max =sysclk/bps - 1;
parameter   delay_half=delay_max /2;

reg [1:0]   rx_reg;//二级寄存 
wire        flag;//下降沿信号
reg         rx_en;
reg [15:0]  cnt_bps;//波特率计数，1bit时间
reg [3:0 ]  cnt_bit;//8bit计数
reg [7:0]   data_reg;//数据寄存 

always@(posedge clk)
if(!rst_n)
    rx_reg <= 2'b11;
else 
    rx_reg <= {rx_reg[0],rx};//11 10 00 01 11

//获取下降沿
assign flag = (rx_reg == 2'b10)? 1:0;

always@(posedge clk)
if(!rst_n)
    rx_en <= 0;
else if(flag ==1)
    rx_en <= 1;
else if(cnt_bps == delay_half && cnt_bit == 9)
    rx_en <=0;
else
    rx_en <= rx_en;

//1bit时间计数
always@(posedge clk)
if(!rst_n)
    cnt_bps <= 0;
else if(rx_en == 1)begin
    if(cnt_bps ==delay_max)
        cnt_bps <=0;
    else
        cnt_bps <= cnt_bps + 1;
end
else
    cnt_bps <= 0;


//bit计数
always@(posedge clk)
if(!rst_n)
    cnt_bit <= 0;
else if(rx_en ==1)begin
    if(cnt_bps == delay_max)begin
        if(cnt_bit == 9)
            cnt_bit <= 0;
        else
            cnt_bit <= cnt_bit +1;
    end
    else
        cnt_bit <= cnt_bit;
end
else    
    cnt_bit <= 0;

//接收数据
always@(posedge clk)
if(!rst_n)
    data_reg <=0;
else if(cnt_bit >= 1 && cnt_bit <= 8 && cnt_bps == delay_half)
    data_reg[cnt_bit - 1] <= rx_reg[1];//从高到低寄存rx数据
else if(cnt_bit == 0)
    data_reg <= 0;
else
    data_reg <= data_reg;


assign data = (cnt_bit == 9)? data_reg :0;
assign done_rx =(cnt_bit ==9 && cnt_bps == delay_half)? 1:0;







endmodule