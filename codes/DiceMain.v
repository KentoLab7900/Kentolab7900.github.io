`timescale 1ns / 1ps

module Dice(input CLK, BTN_U, BTN_D, BTN_L, BTN_R, RESET_C, input [3:0] DIP_SW,
    output [11:0] Dice_Seg7_Thousands_Place, Dice_Seg7_Hundreds_Place, Dice_Seg7_Tens_Place, Dice_Seg7_Ones_Place,
    output [15:0] Dice_Green_LED);

    //BTN_Uを押すと、チャタリング考慮分の時間経過後にサイコロを回し始める。
    //もう一度BTN_Uを押すと、チャタリング考慮分の時間経過後、サイコロは止まる。トグル動作。
    //サイコロのカウントアップは10nsに一回(9999までカウントしたら0000に戻る。)なので、狙った数字は出せない。
    //BTN_Uを押す瞬間はCLK(10ns)でサンプリングする。通常、BTN_Uは20msでサンプリングするが、それだと0000しか出ない。
    parameter [20:0] Chattering_Removal_Cycle = 21'd200_0000; //チャタリング除去用。
    reg [20:0] Dice_Chattering_Removal = 21'd0;
    always @(posedge CLK)
    if(DIP_SW == 4'b1000)
        begin
            if(BTN_U == 1'b1 && Dice_Chattering_Removal < Chattering_Removal_Cycle)
                Dice_Chattering_Removal <= Dice_Chattering_Removal + 1'b1;
            else if(BTN_U == 1'b0 && Dice_Chattering_Removal == Chattering_Removal_Cycle)
                Dice_Chattering_Removal <= 21'd0;
        end
    else if(DIP_SW != 4'b1000 || RESET_C == 1'b1)
        Dice_Chattering_Removal <= 21'd0;

    reg Dice_Run_Stop = 1'b0;
    always @(posedge CLK)
    if(BTN_U == 1'b1 && Dice_Chattering_Removal == (Chattering_Removal_Cycle - 1'b1))
        Dice_Run_Stop <= ~Dice_Run_Stop;
    else if(DIP_SW != 4'b1000 || RESET_C == 1'b1)
        Dice_Run_Stop <= 1'b0;

        //Dice_Run_Stopが1ビット立っている間、CLKの立ち上がりを数え、0ビットになるとカウントは途中で止まる。
        //止まった時のカウント数はランダムなので、これをサイコロの出目に使用する。出目は4桁。
    reg [13:0] Dice_Count = 14'd0;
    always @(posedge CLK)
    if(Dice_Run_Stop == 1'b1)
        Dice_Count <= (Dice_Count < 14'd9999) ? Dice_Count + 1'b1 : 14'd0;
    else if(DIP_SW != 4'b1000 || RESET_C == 1'b1)
        Dice_Count <= 14'd0;

        //Dice_Countでカウントした四桁の数字を、一桁ずつ分解する。
    wire [3:0] Dice_Ones_Place = Dice_Count % 4'd10; //一の位。
    wire [3:0] Dice_Tens_Place = (Dice_Count % 7'd100) / 4'd10; //十の位。
    wire [3:0] Dice_Hundreds_Place = (Dice_Count % 10'd1000) / 7'd100; //百の位。
    wire [3:0] Dice_Thousands_Place = Dice_Count / 10'd1000; //千の位。

    //サイコロを振っている間、7セグと緑LEDの光を左から右へ点滅させる。
    //Dice_Run_Mode_Flash_Cycle * 10^-8[sec]に一回のペースで点滅させる。
    parameter [25:0] Dice_Run_Mode_Flash_Cycle = 26'd1000_0000;
    reg [25:0] Dice_Run_Mode_Flash_Cycle_Count = 26'd0;
    always @(posedge CLK)
    if(Dice_Run_Stop ==1'b1)
        begin
            Dice_Run_Mode_Flash_Cycle_Count <=
            (Dice_Run_Mode_Flash_Cycle_Count < Dice_Run_Mode_Flash_Cycle - 1'b1) ? 
	    Dice_Run_Mode_Flash_Cycle_Count + 1'b1 : 26'd0;
        end
    else if(DIP_SW != 4'b1000 || RESET_C == 1'b1)
        Dice_Run_Mode_Flash_Cycle_Count <= 26'd0;

    reg[2:0] Dice_Run_Mode_Flash_Exchange = 3'd0;
    always @(posedge CLK)
    if(Dice_Run_Mode_Flash_Cycle_Count == Dice_Run_Mode_Flash_Cycle - 1'b1)
        begin
            Dice_Run_Mode_Flash_Exchange <= (Dice_Run_Mode_Flash_Exchange < 3'd3) ? 
	    Dice_Run_Mode_Flash_Exchange + 1'b1 : 3'd0;
        end
    else if(DIP_SW != 4'b1000 || RESET_C == 1'b1)
        Dice_Run_Mode_Flash_Exchange <= 3'd0;

        //カウントした数値を7セグLEDにデコード。
    function [11:0] Dice_Seg7_Decode(input Dice_Run_Stop, [2:0] Dice_Run_Mode_Flash_Exchange, [3:0] Dice_Place);
        if(Dice_Run_Stop == 1'b0)
            case(Dice_Place)
                4'd0:Dice_Seg7_Decode = 12'b0000_0_1000000; //0
                4'd1:Dice_Seg7_Decode = 12'b0000_0_1111001; //1
                4'd2:Dice_Seg7_Decode = 12'b0000_0_0100100; //2
                4'd3:Dice_Seg7_Decode = 12'b0000_0_0110000; //3
                4'd4:Dice_Seg7_Decode = 12'b0000_0_0011001; //4
                4'd5:Dice_Seg7_Decode = 12'b0000_0_0010010; //5
                4'd6:Dice_Seg7_Decode = 12'b0000_0_0000010; //6
                4'd7:Dice_Seg7_Decode = 12'b0000_0_1011000; //7
                4'd8:Dice_Seg7_Decode = 12'b0000_0_0000000; //8
                4'd9:Dice_Seg7_Decode = 12'b0000_0_0010000; //9
                default:Dice_Seg7_Decode = 12'b0000_0_1000000; //初期値0
            endcase
        else if(Dice_Run_Stop == 1'b1)
            case(Dice_Run_Mode_Flash_Exchange)
                3'd0:Dice_Seg7_Decode = 12'b0111_1_0000000;
                3'd1:Dice_Seg7_Decode = 12'b1011_1_0000000;
                3'd2:Dice_Seg7_Decode = 12'b1101_1_0000000;
                3'd3:Dice_Seg7_Decode = 12'b1110_1_0000000;
                default:Dice_Seg7_Decode = 12'b0111_1_0000000;
            endcase
    endfunction

    assign Dice_Seg7_Thousands_Place = Dice_Seg7_Decode(Dice_Run_Stop,Dice_Run_Mode_Flash_Exchange,Dice_Thousands_Place)
				       | 12'b0111_1_0000000;
    assign Dice_Seg7_Hundreds_Place = Dice_Seg7_Decode(Dice_Run_Stop,Dice_Run_Mode_Flash_Exchange,Dice_Hundreds_Place)
				      | 12'b1011_1_0000000;
    assign Dice_Seg7_Tens_Place = Dice_Seg7_Decode(Dice_Run_Stop,Dice_Run_Mode_Flash_Exchange,Dice_Tens_Place)
				  | 12'b1101_1_0000000;
    assign Dice_Seg7_Ones_Place = Dice_Seg7_Decode(Dice_Run_Stop,Dice_Run_Mode_Flash_Exchange,Dice_Ones_Place)
				  | 12'b1110_1_0000000;