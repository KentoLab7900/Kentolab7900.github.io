`timescale 1ns / 1ps

module Counter(input CLK, BTN_U, BTN_D, BTN_L, BTN_R, RESET_C,input [3:0] DIP_SW,
    output [11:0]Counter_Seg7_Thousands_Place, Counter_Seg7_Hundreds_Place, 
           Counter_Seg7_Tens_Place, Counter_Seg7_Ones_Place,
    output [15:0] Counter_Green_LED);

    //U、Dボタンを押すと、7セグの数字がカウントアップ、ダウンする。

    //チャタリング除去の下準備。Chattering_Removalは周波数100MHzのCLKをChattering_removal回まで数え上げる。
    //各ボタンの状態はChattering_Removalが0に戻った時にサンプリングする。
    //サンプリング周期は10^-5 * Chattering_removal_Cycle[msec]。今回は20ms位にする。
    parameter [20:0] Chattering_Removal_Cycle = 21'd200_0000; //チャタリング除去用。
    reg [20:0] Chattering_Removal = 21'd0;
    always @(posedge CLK)
    Chattering_Removal <= (Chattering_Removal < Chattering_Removal_Cycle) ? Chattering_Removal + 1'b1 : 21'd0;

    //ボタンを押すとチャタリングを除去したCounter_BTN_X_Chattering_Removalが立ち上がり、
    //次のクロックでCounter_BTN_X_Chattering_Removal_Bufferが立ち上がり、
    //次のクロックでCounter_BTN_X_One_Pulseがパルス一個分だけ立ち上がる。
    reg Counter_BTN_U_Chattering_Removal = 1'b0;
    reg Counter_BTN_D_Chattering_Removal = 1'b0;
    always @(posedge CLK)
    if(Chattering_Removal == 1'b1)
        if(DIP_SW == 4'b0001)
        begin
            Counter_BTN_U_Chattering_Removal <= BTN_U;
            Counter_BTN_D_Chattering_Removal <= BTN_D;
        end

    reg Counter_BTN_U_Chattering_Removal_Buffer = 1'b0;
    reg Counter_BTN_D_Chattering_Removal_Buffer = 1'b0;
    always @(posedge CLK)
    begin
        Counter_BTN_U_Chattering_Removal_Buffer <= Counter_BTN_U_Chattering_Removal;
        Counter_BTN_D_Chattering_Removal_Buffer <= Counter_BTN_D_Chattering_Removal;
    end

    wire Counter_BTN_U_One_Pulse = Counter_BTN_U_Chattering_Removal & ~Counter_BTN_U_Chattering_Removal_Buffer;
    wire Counter_BTN_D_One_Pulse = Counter_BTN_D_Chattering_Removal & ~Counter_BTN_D_Chattering_Removal_Buffer;

    //ボタンUを押すと9999までカウントアップする。9999まで行くと0000に戻る。ボタンDでカウントダウン。
    reg [13:0] Counter_Number = 14'd0;
    always @(posedge CLK)
    if(Counter_BTN_U_One_Pulse == 1'b1)
        Counter_Number <= (Counter_Number < 14'd9999) ? Counter_Number + 1'b1 : 14'd0;
    else if(Counter_BTN_D_One_Pulse == 1'b1)
        Counter_Number <= (14'd0 < Counter_Number) ? Counter_Number - 1'b1 : 14'd9999;
    else if(RESET_C == 1'b1 | DIP_SW != 4'b0001)
        Counter_Number <= 14'd0;

        //Counter_Numberの各桁を抜き出す。
    wire [3:0] Counter_Thousands_Place = Counter_Number / 10'd1000;
    wire [3:0] Counter_Hundreds_Place = (Counter_Number % 10'd1000) / 7'd100;
    wire [3:0] Counter_Tens_Place = (Counter_Number % 7'd100) / 4'd10;
    wire [3:0] Counter_Ones_Place = Counter_Number % 4'd10;

    //Counter_XXX_Placeの各数字を7セグにデコード。
    function [11:0] Counter_Seg7_Decode(input [3:0] in);
        case(in)
            4'd0:Counter_Seg7_Decode = 12'b0000_0_1000000; //0
            4'd1:Counter_Seg7_Decode = 12'b0000_0_1111001; //1
            4'd2:Counter_Seg7_Decode = 12'b0000_0_0100100; //2
            4'd3:Counter_Seg7_Decode = 12'b0000_0_0110000; //3
            4'd4:Counter_Seg7_Decode = 12'b0000_0_0011001; //4
            4'd5:Counter_Seg7_Decode = 12'b0000_0_0010010; //5
            4'd6:Counter_Seg7_Decode = 12'b0000_0_0000010; //6
            4'd7:Counter_Seg7_Decode = 12'b0000_0_1011000; //7
            4'd8:Counter_Seg7_Decode = 12'b0000_0_0000000; //8
            4'd9:Counter_Seg7_Decode = 12'b0000_0_0010000; //9
            default:Counter_Seg7_Decode = 12'b0000_0_1000000; //初期値0
        endcase
    endfunction

    assign Counter_Seg7_Thousands_Place = Counter_Seg7_Decode(Counter_Thousands_Place) | 12'b0111_1_0000000;
    assign Counter_Seg7_Hundreds_Place = Counter_Seg7_Decode(Counter_Hundreds_Place) | 12'b1011_1_0000000;
    assign Counter_Seg7_Tens_Place = Counter_Seg7_Decode(Counter_Tens_Place) | 12'b1101_1_0000000;
    assign Counter_Seg7_Ones_Place = Counter_Seg7_Decode(Counter_Ones_Place) | 12'b1110_1_0000000;