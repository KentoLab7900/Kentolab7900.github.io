`timescale 1ns / 1ps

module Timer(input CLK, BTN_U, BTN_D, BTN_L, BTN_R, RESET_C,input [3:0] DIP_SW,
    output [11:0] Time_Seg7_Hour_Tens_Place, Time_Seg7_Hour_Ones_Place, 
		  Time_Seg7_Minute_Tens_Place, Time_Seg7_Minute_Ones_Place,
    output [15:0] Time_Green_LED);

    //ボタンの操作で時刻を設定できるようにする。時計用の変数の頭にはTimeを使う。ClockだとCLKと紛らわしいので却下。
    //7セグで時間と分、緑LEDの左側が何十秒か、右側が何秒かを表す。

    //チャタリング除去の下準備。Chattering_Removalは周波数100MHzのCLKをChattering_removal回まで数え上げる。
    //各ボタンの状態はChattering_Removalが0に戻った時にサンプリングする。
    //サンプリング周期は10^-5 * Chattering_removal_Cycle[msec]。今回は20ms位にする。
    parameter [20:0] Chattering_Removal_Cycle = 21'd200_0000; //チャタリング除去用。
    reg [20:0] Chattering_Removal = 21'd0;
    always @(posedge CLK)
    Chattering_Removal <= (Chattering_Removal < Chattering_Removal_Cycle) ? Chattering_Removal + 1'b1 : 21'd0;

    //ボタンのON、OFFを認識するための記述。Time_BTN_X_Chattering_Removalはチャタリングを除去したボタンの信号。
    reg Time_RESET_C_Chattering_Removal = 1'b0;
    reg Time_BTN_U_Chattering_Removal = 1'b0;
    reg Time_BTN_D_Chattering_Removal = 1'b0;
    reg Time_BTN_L_Chattering_Removal = 1'b0;
    reg Time_BTN_R_Chattering_Removal = 1'b0;
    always @(posedge CLK)
    if(DIP_SW == 4'b0100)
        if(Chattering_Removal == 21'd0)
        begin
            Time_RESET_C_Chattering_Removal <= RESET_C;
            Time_BTN_U_Chattering_Removal <= BTN_U;
            Time_BTN_D_Chattering_Removal <= BTN_D;
            Time_BTN_L_Chattering_Removal <= BTN_L;
            Time_BTN_R_Chattering_Removal <= BTN_R;
        end

    //Time_BTN_X_Chattering_Removalが立ち上がると、
    //次のCLKの立ち上がりでTime_BTN_X_Chattering_Removal_Bufferが立ち上がる。
    reg Time_BTN_U_Chattering_Removal_Buffer = 1'b0;
    reg Time_BTN_D_Chattering_Removal_Buffer = 1'b0;
    reg Time_BTN_L_Chattering_Removal_Buffer = 1'b0;
    reg Time_BTN_R_Chattering_Removal_Buffer = 1'b0;
    always @(posedge CLK)
    begin
        Time_BTN_U_Chattering_Removal_Buffer <= Time_BTN_U_Chattering_Removal;
        Time_BTN_D_Chattering_Removal_Buffer <= Time_BTN_D_Chattering_Removal;
        Time_BTN_L_Chattering_Removal_Buffer <= Time_BTN_L_Chattering_Removal;
        Time_BTN_R_Chattering_Removal_Buffer <= Time_BTN_R_Chattering_Removal;
    end

    //Time_BTN_X_Chattering_Removal_Bufferが立ち上がると、Time_BTN_X_One_PulseがCLK一個分だけ立ち上がる。
    wire Time_BTN_U_One_Pulse = Time_BTN_U_Chattering_Removal & ~Time_BTN_U_Chattering_Removal_Buffer;
    wire Time_BTN_D_One_Pulse = Time_BTN_D_Chattering_Removal & ~Time_BTN_D_Chattering_Removal_Buffer;
    wire Time_BTN_L_One_Pulse = Time_BTN_L_Chattering_Removal & ~Time_BTN_L_Chattering_Removal_Buffer;
    wire Time_BTN_R_One_Pulse = Time_BTN_R_Chattering_Removal & ~Time_BTN_R_Chattering_Removal_Buffer;

    //RESET_Cはモード切り替えに使う。普通に時間を刻む時計モードと、時刻を設定する設定モード。
    //Time_Setting_Modeが1bit立っている時が設定モード。
    reg Time_Setting_Mode = 1'b0;
    always @(posedge Time_RESET_C_Chattering_Removal)
    Time_Setting_Mode <= ~Time_Setting_Mode;

    //設定モードでボタンL、Rを操作をすると、時間、分、秒のどこを設定するか切り替えられる。
    reg [1:0] Time_Switch = 2'd0;
    always @(posedge CLK)
    if(Time_Setting_Mode == 1'b1)
        if(Time_BTN_L_One_Pulse == 1'b1)
            Time_Switch <= (Time_Switch != 2'd0) ? Time_Switch - 1'b1 : 2'd2;
        else if(Time_BTN_R_One_Pulse == 1'b1)
            Time_Switch <= (Time_Switch != 2'd2) ? Time_Switch + 1'b1 : 2'd0;

    //設定モードでは、時間、分、秒のうち、設定中の箇所のLEDが点滅する。
    //点滅周期はTime_LED_Flash_Cycle * 10^-8[sec]で決定。
    parameter [25:0] Time_LED_Flash_Cycle = 26'd2500_0000;
    reg [25:0] Time_CLK_Count_For_Setting_Mode_Flash = 26'd0;
    always @(posedge CLK)
    if(Time_Setting_Mode == 1'b1)
        Time_CLK_Count_For_Setting_Mode_Flash <=
        (Time_CLK_Count_For_Setting_Mode_Flash < (Time_LED_Flash_Cycle - 1'b1)) ? 
        Time_CLK_Count_For_Setting_Mode_Flash + 1'b1 : 26'd0;

    reg Time_Flash_Setting_Mode = 1'b0;
    always @(posedge CLK)
    if(Time_Setting_Mode == 1'b1)
        begin
            if(Time_CLK_Count_For_Setting_Mode_Flash == (Time_LED_Flash_Cycle - 1'b1))
                Time_Flash_Setting_Mode <= ~Time_Flash_Setting_Mode;
        end
    else if(Time_Setting_Mode == 1'b0)
        Time_Flash_Setting_Mode <= 1'b0;

        //CLKの周期10nsを1_0000_0000回数え、1秒を数える。
    parameter [26:0] Time_CLK_Count_For_Setting_Mode = 27'd1_0000_0000;
    reg [26:0] Time_1_Second = 27'd0;
    always @(posedge CLK)
    if(Time_Setting_Mode == 1'b0)
        Time_1_Second <= (Time_1_Second < Time_CLK_Count_For_Setting_Mode - 1'b1) ? Time_1_Second + 1'b1 : 27'd0;

        //1日は86400秒。Time_1_Secondを86400回数え、一日を認識させる。
        //設定モードではそのカウントを一時停止し、ボタンU、Dの操作で時刻設定出来るようにする。
    reg [16:0] Time_1_Day = 17'd0;
    always @(posedge CLK)
    if(Time_Setting_Mode == 1'b0)
        begin
            if(Time_1_Second == Time_CLK_Count_For_Setting_Mode - 1'b1)
                Time_1_Day <= (Time_1_Day < (17'd86400 - 1'b1)) ? Time_1_Day + 1'b1 : 17'd0;
        end
    else if(Time_Setting_Mode == 1'b1)
    begin
        if(Time_Switch == 2'd0)
            begin
                if(Time_BTN_U_One_Pulse == 1'b1)
                    Time_1_Day <= (Time_Hour < 5'd23) ? Time_1_Day + 12'd3600 : Time_1_Day - (12'd3600 * 5'd23);
                else if(Time_BTN_D_One_Pulse == 1'b1)
                    Time_1_Day <= (5'd00 < Time_Hour) ? Time_1_Day - 12'd3600 : Time_1_Day + (12'd3600 * 5'd23);
            end
        else if(Time_Switch == 2'd1)
            begin
                if(Time_BTN_U_One_Pulse == 1'b1)
                    Time_1_Day <= (Time_Minute < 6'd59) ? Time_1_Day + 6'd60 : Time_1_Day - (10'd60 * 6'd59);
                else if(Time_BTN_D_One_Pulse == 1'b1)
                    Time_1_Day <= (6'd00 < Time_Minute) ? Time_1_Day - 6'd60 : Time_1_Day + (10'd60 * 6'd59);
            end
        else if(Time_Switch == 2'd2)
        begin
            if(Time_BTN_U_One_Pulse == 1'b1)
                Time_1_Day <= (Time_Second < 6'd59) ? Time_1_Day + 1'd1 : Time_1_Day - 6'd59;
            else if(Time_BTN_D_One_Pulse == 1'b1)
                Time_1_Day <= (6'd00 < Time_Second) ? Time_1_Day - 1'd1 : Time_1_Day + 6'd59;
        end
    end

    wire [4:0] Time_Hour = Time_1_Day / 12'd3600;
    wire [5:0] Time_Minute = (Time_1_Day % 12'd3600) / 6'd60;
    wire [5:0] Time_Second = Time_1_Day % 6'd60;

    //Time_1_Dayを時間の十の位、一の位、分の十の位、一の位、秒の十の位、一の位に分解する。
    wire [3:0] Time_Hour_Tens_Place = Time_Hour / 4'd10;
    wire [3:0] Time_Hour_Ones_Place = Time_Hour % 4'd10;
    wire [3:0] Time_Minute_Tens_Place = Time_Minute / 4'd10;
    wire [3:0] Time_Minute_Ones_Place = Time_Minute % 4'd10;
    wire [3:0] Time_Second_Tens_Place = Time_Second / 4'd10;
    wire [3:0] Time_Second_Ones_Place = Time_Second % 4'd10;

    //分解した時間、分、秒を、7セグと緑LEDにデコード。
    function [11:0] Time_Seg7_Decode(input [3:0] Time_Place);
        case(Time_Place)
            4'd0:Time_Seg7_Decode = 12'b0000_0_1000000; //0
            4'd1:Time_Seg7_Decode = 12'b0000_0_1111001; //1
            4'd2:Time_Seg7_Decode = 12'b0000_0_0100100; //2
            4'd3:Time_Seg7_Decode = 12'b0000_0_0110000; //3
            4'd4:Time_Seg7_Decode = 12'b0000_0_0011001; //4
            4'd5:Time_Seg7_Decode = 12'b0000_0_0010010; //5
            4'd6:Time_Seg7_Decode = 12'b0000_0_0000010; //6
            4'd7:Time_Seg7_Decode = 12'b0000_0_1011000; //7
            4'd8:Time_Seg7_Decode = 12'b0000_0_0000000; //8
            4'd9:Time_Seg7_Decode = 12'b0000_0_0010000; //9
            default:Time_Seg7_Decode = 12'b0000_0_1000000; //初期値0
        endcase
    endfunction

    reg [11:0] Time_Seg7_Hour_Tens_Place = 12'b0000_0_0000000;
    reg [11:0] Time_Seg7_Hour_Ones_Place = 12'b0000_0_0000000;
    reg [11:0] Time_Seg7_Minute_Tens_Place = 12'b0000_0_0000000;
    reg [11:0] Time_Seg7_Minute_Ones_Place = 12'b0000_0_0000000;
    
    always @(posedge CLK)
    if(Time_Flash_Setting_Mode == 1'b0)
        begin
            Time_Seg7_Hour_Tens_Place <= Time_Seg7_Decode(Time_Hour_Tens_Place) | 12'b0111_1_0000000;
            Time_Seg7_Hour_Ones_Place <= Time_Seg7_Decode(Time_Hour_Ones_Place) | 12'b1011_0_0000000;
            Time_Seg7_Minute_Tens_Place <= Time_Seg7_Decode(Time_Minute_Tens_Place) | 12'b1101_1_0000000;
            Time_Seg7_Minute_Ones_Place <= Time_Seg7_Decode(Time_Minute_Ones_Place) | 12'b1110_1_0000000;
        end
    else if(Time_Flash_Setting_Mode == 1'b1)
        if(Time_Switch == 2'd0)
            begin
                Time_Seg7_Hour_Tens_Place[11] <= 1'b1;
                Time_Seg7_Hour_Ones_Place[10] <= 1'b1;
            end
        else if(Time_Switch == 2'd1)
        begin
            Time_Seg7_Minute_Tens_Place[9] <= 1'b1;
            Time_Seg7_Minute_Ones_Place[8] <= 1'b1;
        end

    reg [6:0] Time_Green_LED_Second_Tens_Place = 7'b0;
    always @(posedge CLK)
    if(Time_Flash_Setting_Mode == 1'b0)
        case(Time_Second_Tens_Place)
            3'd0:Time_Green_LED_Second_Tens_Place <= 7'b00000_00; //末尾2bitはずっと消灯。
            3'd1:Time_Green_LED_Second_Tens_Place <= 7'b10000_00;
            3'd2:Time_Green_LED_Second_Tens_Place <= 7'b11000_00;
            3'd3:Time_Green_LED_Second_Tens_Place <= 7'b11100_00;
            3'd4:Time_Green_LED_Second_Tens_Place <= 7'b11110_00;
            3'd5:Time_Green_LED_Second_Tens_Place <= 7'b11111_00;
            default:Time_Green_LED_Second_Tens_Place <= 7'b00000_00;
        endcase
    else if(Time_Flash_Setting_Mode == 1'b1)
        if(Time_Switch == 2'd2)
            Time_Green_LED_Second_Tens_Place <= 7'b0;

    reg [8:0] Time_Green_LED_Second_Ones_Place = 9'b0;
    always @(posedge CLK)
    if(Time_Flash_Setting_Mode == 1'b0)
        case(Time_Second_Ones_Place)
            4'd0:Time_Green_LED_Second_Ones_Place <= 9'b0_0000_0000;
            4'd1:Time_Green_LED_Second_Ones_Place <= 9'b1_0000_0000;
            4'd2:Time_Green_LED_Second_Ones_Place <= 9'b1_1000_0000;
            4'd3:Time_Green_LED_Second_Ones_Place <= 9'b1_1100_0000;
            4'd4:Time_Green_LED_Second_Ones_Place <= 9'b1_1110_0000;
            4'd5:Time_Green_LED_Second_Ones_Place <= 9'b1_1111_0000;
            4'd6:Time_Green_LED_Second_Ones_Place <= 9'b1_1111_1000;
            4'd7:Time_Green_LED_Second_Ones_Place <= 9'b1_1111_1100;
            4'd8:Time_Green_LED_Second_Ones_Place <= 9'b1_1111_1110;
            4'd9:Time_Green_LED_Second_Ones_Place <= 9'b1_1111_1111;
            default:Time_Green_LED_Second_Ones_Place <= 9'b0_0000_0000;
        endcase
    else if(Time_Flash_Setting_Mode == 1'b1)
        if(Time_Switch == 2'd2)
            Time_Green_LED_Second_Ones_Place <= 9'b0;

    assign Time_Green_LED = {Time_Green_LED_Second_Tens_Place, Time_Green_LED_Second_Ones_Place};

endmodule