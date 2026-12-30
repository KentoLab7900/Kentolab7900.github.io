`timescale 1ns / 1ps

module Stop_Watch(input CLK, BTN_U, BTN_D, BTN_L, BTN_R, RESET_C,input [3:0] DIP_SW,
    output [11:0] Watch_Seg7_Thousands_Place, Watch_Seg7_Hundreds_Place, Watch_Seg7_Tens_Place, Watch_Seg7_Ones_Place,
    output [15:0] Watch_Green_LED);

    //BTN_Uを押すとチャタリングを除去した信号Watch_Chattering_Removalが立つ。
    parameter [20:0] Chattering_Removal_Cycle = 21'd200_0000; //チャタリング除去用。
    reg [20:0] Watch_Chattering_Removal = 21'd0;
    always @(posedge CLK)
    if(DIP_SW == 4'b0010)
        begin
            if(BTN_U == 1'b1 && Watch_Chattering_Removal < Chattering_Removal_Cycle)
                Watch_Chattering_Removal <= Watch_Chattering_Removal + 1'b1;
            else if(BTN_U == 1'b0 && Watch_Chattering_Removal == Chattering_Removal_Cycle)
                Watch_Chattering_Removal <= 21'd0;
        end
    else if(DIP_SW != 4'b0010 || RESET_C == 1'b1)
        Watch_Chattering_Removal <= 21'd0;

    //Watch_Chattering_Removalが立つと、Watch_Run_Stopが反転。1bit立っている時、ストップウォッチのカウンタがスタート。
    reg Watch_Run_Stop = 1'b0;
    always @(posedge CLK)
    if(BTN_U == 1'b1 && Watch_Chattering_Removal == (Chattering_Removal_Cycle - 1'b1))
        Watch_Run_Stop <= ~Watch_Run_Stop;
    else if(DIP_SW != 4'b0010 || RESET_C == 1'b1)
        Watch_Run_Stop <= 1'b0;

    //Watch_Run_Stopが1bit立っている間、Watch_Unit_Time_Cycle * 10**5[msec]毎にWatch_Unit_Timeがカウントアップし、
    //7セグの一桁目がカウントアップ。7セグは99.99秒まで表示する。
    parameter [19:0] Watch_Unit_Time_Cycle = 20'd100_0000;
    reg [19:0] Watch_Unit_Time = 20'd0;
    always @(posedge CLK)
    if(Watch_Run_Stop == 1'b1)
        Watch_Unit_Time <= (Watch_Unit_Time < (Watch_Unit_Time_Cycle - 1'b1)) ? Watch_Unit_Time + 1'b1 : 20'd0;
    else if(DIP_SW != 4'b0010 || RESET_C == 1'b1)
        Watch_Unit_Time <= 20'd0;

    reg [13:0] Watch_Unit_Time_Count = 14'd0;
    always @(posedge CLK)
    if((Watch_Unit_Time == (Watch_Unit_Time_Cycle - 1'b1)) && (Watch_Unit_Time_Count < 14'd9999))
        Watch_Unit_Time_Count <= Watch_Unit_Time_Count + 1'b1;
    else if(DIP_SW != 4'b0010 || RESET_C == 1'b1)
        Watch_Unit_Time_Count <= 14'd0;

        //Watch_Unit_Time_Countの各桁を抜き出す。
    wire [3:0] Watch_Thousands_Place = Watch_Unit_Time_Count / 10'd1000;
    wire [3:0] Watch_Hundreds_Place = (Watch_Unit_Time_Count % 10'd1000) / 7'd100;
    wire [3:0] Watch_Tens_Place = (Watch_Unit_Time_Count % 7'd100) / 4'd10;
    wire [3:0] Watch_Ones_Place = Watch_Unit_Time_Count % 4'd10;

    //Watch_XXX_Placeの各数字を7セグにデコード。
    function [11:0] Watch_Seg7_Decode(input [3:0] in);
        case(in)
            4'd0:Watch_Seg7_Decode = 12'b0000_0_1000000; //0
            4'd1:Watch_Seg7_Decode = 12'b0000_0_1111001; //1
            4'd2:Watch_Seg7_Decode = 12'b0000_0_0100100; //2
            4'd3:Watch_Seg7_Decode = 12'b0000_0_0110000; //3
            4'd4:Watch_Seg7_Decode = 12'b0000_0_0011001; //4
            4'd5:Watch_Seg7_Decode = 12'b0000_0_0010010; //5
            4'd6:Watch_Seg7_Decode = 12'b0000_0_0000010; //6
            4'd7:Watch_Seg7_Decode = 12'b0000_0_1011000; //7
            4'd8:Watch_Seg7_Decode = 12'b0000_0_0000000; //8
            4'd9:Watch_Seg7_Decode = 12'b0000_0_0010000; //9
            default:Watch_Seg7_Decode = 12'b0000_0_1000000; //初期値0
        endcase
    endfunction

    assign Watch_Seg7_Thousands_Place = Watch_Seg7_Decode(Watch_Thousands_Place) | 12'b0111_1_0000000;
    assign Watch_Seg7_Hundreds_Place = Watch_Seg7_Decode(Watch_Hundreds_Place) | 12'b1011_0_0000000;
    assign Watch_Seg7_Tens_Place = Watch_Seg7_Decode(Watch_Tens_Place) | 12'b1101_1_0000000;
    assign Watch_Seg7_Ones_Place = Watch_Seg7_Decode(Watch_Ones_Place) | 12'b1110_1_0000000;