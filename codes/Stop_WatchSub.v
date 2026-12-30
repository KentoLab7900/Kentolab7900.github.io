    //緑LEDのグラデーション用の記述。オマケ機能。
    //Watch_Pulse_Width_Parameterの周期で、パルス幅の違う信号を生成する。
    parameter [6:0] Watch_Pulse_Width_Parameter = 7'd64;
    reg [6:0] Watch_Pulse_Width_Count = 7'd0;
    always @(posedge CLK)
    if(DIP_SW == 4'b0010)
        Watch_Pulse_Width_Count <= (Watch_Pulse_Width_Count < Watch_Pulse_Width_Parameter - 1'b1) ? 
	Watch_Pulse_Width_Count + 1'b1 : 1'b0;

    reg [31:0] Watch_Green_LED_Flash_Cycle = 32'd0;
    always @(posedge CLK)
    case(Watch_Pulse_Width_Count)
        7'd00:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1111_1111_1110_0000; //1
        7'd01:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1111_1111_1100_0000; //2
        7'd02:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1111_1111_1000_0000; //3
        7'd03:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1111_1111_0000_0000; //4
        7'd04:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1111_1110_0000_0000; //5
        7'd05:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1111_1100_0000_0000; //6
        7'd06:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1111_1000_0000_0000; //7
        7'd07:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1111_0000_0000_0000; //8
        7'd08:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1110_0000_0000_0000; //9
        7'd09:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1100_0000_0000_0000; //10
        7'd10:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_1000_0000_0000_0000; //11
        7'd11:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1111_0000_0000_0000_0000; //12
        7'd12:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1110_0000_0000_0000_0000; //13
        7'd13:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1100_0000_0000_0000_0000; //14
        7'd14:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_1000_0000_0000_0000_0000; //15
        7'd15:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1111_0000_0000_0000_0000_0000; //16
        7'd16:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1110_0000_0000_0000_0000_0000; //17
        7'd17:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1100_0000_0000_0000_0000_0000; //18
        7'd18:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_1000_0000_0000_0000_0000_0000; //19
        7'd19:Watch_Green_LED_Flash_Cycle <= 32'b1111_1111_0000_0000_0000_0000_0000_0000; //20
        7'd20:Watch_Green_LED_Flash_Cycle <= 32'b1111_1110_0000_0000_0000_0000_0000_0000; //21
        7'd21:Watch_Green_LED_Flash_Cycle <= 32'b1111_1110_0000_0000_0000_0000_0000_0000; //22
        7'd22:Watch_Green_LED_Flash_Cycle <= 32'b1111_1110_0000_0000_0000_0000_0000_0000; //23
        7'd23:Watch_Green_LED_Flash_Cycle <= 32'b1111_1110_0000_0000_0000_0000_0000_0000; //24
        7'd24:Watch_Green_LED_Flash_Cycle <= 32'b1111_1110_0000_0000_0000_0000_0000_0000; //25
        7'd25:Watch_Green_LED_Flash_Cycle <= 32'b1111_1110_0000_0000_0000_0000_0000_0000; //26
        7'd26:Watch_Green_LED_Flash_Cycle <= 32'b1111_1100_0000_0000_0000_0000_0000_0000; //27
        7'd27:Watch_Green_LED_Flash_Cycle <= 32'b1111_1100_0000_0000_0000_0000_0000_0000; //28
        7'd28:Watch_Green_LED_Flash_Cycle <= 32'b1111_1100_0000_0000_0000_0000_0000_0000; //29
        7'd29:Watch_Green_LED_Flash_Cycle <= 32'b1111_1100_0000_0000_0000_0000_0000_0000; //30
        7'd30:Watch_Green_LED_Flash_Cycle <= 32'b1111_1100_0000_0000_0000_0000_0000_0000; //31
        7'd31:Watch_Green_LED_Flash_Cycle <= 32'b1111_1100_0000_0000_0000_0000_0000_0000; //32
        7'd32:Watch_Green_LED_Flash_Cycle <= 32'b1111_1000_0000_0000_0000_0000_0000_0000; //33
        7'd33:Watch_Green_LED_Flash_Cycle <= 32'b1111_1000_0000_0000_0000_0000_0000_0000; //34
        7'd34:Watch_Green_LED_Flash_Cycle <= 32'b1111_1000_0000_0000_0000_0000_0000_0000; //35
        7'd35:Watch_Green_LED_Flash_Cycle <= 32'b1111_1000_0000_0000_0000_0000_0000_0000; //36
        7'd36:Watch_Green_LED_Flash_Cycle <= 32'b1111_1000_0000_0000_0000_0000_0000_0000; //37
        7'd37:Watch_Green_LED_Flash_Cycle <= 32'b1111_1000_0000_0000_0000_0000_0000_0000; //38
        7'd38:Watch_Green_LED_Flash_Cycle <= 32'b1111_0000_0000_0000_0000_0000_0000_0000; //39
        7'd39:Watch_Green_LED_Flash_Cycle <= 32'b1111_0000_0000_0000_0000_0000_0000_0000; //40
        7'd40:Watch_Green_LED_Flash_Cycle <= 32'b1111_0000_0000_0000_0000_0000_0000_0000; //41
        7'd41:Watch_Green_LED_Flash_Cycle <= 32'b1111_0000_0000_0000_0000_0000_0000_0000; //42
        7'd42:Watch_Green_LED_Flash_Cycle <= 32'b1111_0000_0000_0000_0000_0000_0000_0000; //43
        7'd43:Watch_Green_LED_Flash_Cycle <= 32'b1111_0000_0000_0000_0000_0000_0000_0000; //44
        7'd44:Watch_Green_LED_Flash_Cycle <= 32'b1110_0000_0000_0000_0000_0000_0000_0000; //45
        7'd45:Watch_Green_LED_Flash_Cycle <= 32'b1110_0000_0000_0000_0000_0000_0000_0000; //46
        7'd46:Watch_Green_LED_Flash_Cycle <= 32'b1110_0000_0000_0000_0000_0000_0000_0000; //47
        7'd47:Watch_Green_LED_Flash_Cycle <= 32'b1110_0000_0000_0000_0000_0000_0000_0000; //48
        7'd48:Watch_Green_LED_Flash_Cycle <= 32'b1110_0000_0000_0000_0000_0000_0000_0000; //49
        7'd49:Watch_Green_LED_Flash_Cycle <= 32'b1110_0000_0000_0000_0000_0000_0000_0000; //50
        7'd50:Watch_Green_LED_Flash_Cycle <= 32'b1100_0000_0000_0000_0000_0000_0000_0000; //51
        7'd51:Watch_Green_LED_Flash_Cycle <= 32'b1100_0000_0000_0000_0000_0000_0000_0000; //52
        7'd52:Watch_Green_LED_Flash_Cycle <= 32'b1100_0000_0000_0000_0000_0000_0000_0000; //53
        7'd53:Watch_Green_LED_Flash_Cycle <= 32'b1100_0000_0000_0000_0000_0000_0000_0000; //54
        7'd54:Watch_Green_LED_Flash_Cycle <= 32'b1100_0000_0000_0000_0000_0000_0000_0000; //55
        7'd55:Watch_Green_LED_Flash_Cycle <= 32'b1100_0000_0000_0000_0000_0000_0000_0000; //56
        7'd56:Watch_Green_LED_Flash_Cycle <= 32'b1100_0000_0000_0000_0000_0000_0000_0000; //57
        7'd57:Watch_Green_LED_Flash_Cycle <= 32'b1000_0000_0000_0000_0000_0000_0000_0000; //58
        7'd58:Watch_Green_LED_Flash_Cycle <= 32'b1000_0000_0000_0000_0000_0000_0000_0000; //59
        7'd59:Watch_Green_LED_Flash_Cycle <= 32'b1000_0000_0000_0000_0000_0000_0000_0000; //60
        7'd60:Watch_Green_LED_Flash_Cycle <= 32'b1000_0000_0000_0000_0000_0000_0000_0000; //61
        7'd61:Watch_Green_LED_Flash_Cycle <= 32'b1000_0000_0000_0000_0000_0000_0000_0000; //62
        7'd62:Watch_Green_LED_Flash_Cycle <= 32'b1000_0000_0000_0000_0000_0000_0000_0000; //63
        7'd63:Watch_Green_LED_Flash_Cycle <= 32'b1000_0000_0000_0000_0000_0000_0000_0000; //64
        default:Watch_Green_LED_Flash_Cycle <= 32'b0000_0000_0000_0000_0000_0000_0000_0000;
    endcase

    //delayモジュールはWatch_Stream_Switchに入力した信号を時間を置いてから出力する。
    //その信号は次のdelayモジュールに入力され、また時間を置いてから出力する。
    //この時間差の出力を緑LEDに左から順に割り当てる。
    //左端の緑LEDがグラデ―ション点滅し始めると、右隣の緑LEDが少し遅れてグラデーション点滅し始め、
    //また少し遅れてその右隣のLEDがグラデーション点滅し始める。
    //人間の目にはグラデーションの波が左から右へ移動しているように見える。
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay01(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW), 
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Via), 
    .Watch_Delay_Out(Watch_Stream_Switch_Delay01));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay02(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW),
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay01),
    .Watch_Delay_Out(Watch_Stream_Switch_Delay02));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay03(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW),
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay02), 
    .Watch_Delay_Out(Watch_Stream_Switch_Delay03));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay04(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW),
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay03),
    .Watch_Delay_Out(Watch_Stream_Switch_Delay04));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay05(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW), 
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay04), 
    .Watch_Delay_Out(Watch_Stream_Switch_Delay05));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay06(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW),
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay05),
    .Watch_Delay_Out(Watch_Stream_Switch_Delay06));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay07(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW),
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay06),
    .Watch_Delay_Out(Watch_Stream_Switch_Delay07));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay08(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW), 
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay07), 
    .Watch_Delay_Out(Watch_Stream_Switch_Delay08));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay09(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW), 
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay08),
    .Watch_Delay_Out(Watch_Stream_Switch_Delay09));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay10(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW), 
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay09),
    .Watch_Delay_Out(Watch_Stream_Switch_Delay10));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay11(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW), 
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay10), 
    .Watch_Delay_Out(Watch_Stream_Switch_Delay11));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay12(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW),
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay11), 
    .Watch_Delay_Out(Watch_Stream_Switch_Delay12));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay13(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW),
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay12), 
    .Watch_Delay_Out(Watch_Stream_Switch_Delay13));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay14(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW), 
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay13), 
    .Watch_Delay_Out(Watch_Stream_Switch_Delay14));
    delay #(.Watch_Stream_Cycle(Watch_Stream_Cycle)) Delay15(.CLK(CLK), .RESET_C(RESET_C), .DIP_SW(DIP_SW), 
    .Watch_Stream_Cycle_Count(Watch_Stream_Cycle_Count_Via), .Watch_Stream_Switch(Watch_Stream_Switch_Delay14), 
    .Watch_Delay_Out(Watch_Stream_Switch_Delay15));

    //グラデーション点滅が波打つのは、ストップウォッチがカウントアップ中だけ。
    parameter [23:0] Watch_Stream_Cycle = 24'd250_0000;
    reg [23:0] Watch_Stream_Cycle_Count = 24'd0;
    always @(posedge CLK)
    if(Watch_Run_Stop == 1'b1)
        Watch_Stream_Cycle_Count <= (Watch_Stream_Cycle_Count < (Watch_Stream_Cycle - 1'b1)) ? 
	Watch_Stream_Cycle_Count + 1'b1 : 24'd0;
    else if(Watch_Run_Stop == 1'b0)
        Watch_Stream_Cycle_Count <= (Watch_Stream_Cycle_Count == (Watch_Stream_Cycle - 1'b1)) ? 
	24'd0 : Watch_Stream_Cycle_Count;

        //下位モジュールと接続するため、信号をwireで中継。
    wire [23:0] Watch_Stream_Cycle_Count_Via = Watch_Stream_Cycle_Count;

    //Watch_Stream_SwitchはWatch_Green_LED_Flash_Cycleのビット指定用。
    //Watch_Stream_Cycleで指定した周期で指定ビットを切り替え、LEDの明るさを少しずつ変えていく。
    reg [5:0] Watch_Stream_Switch = 6'd0;
    always @(posedge CLK)
    if(DIP_SW == 4'b0010 && RESET_C == 1'b0)
        begin
            if(Watch_Stream_Cycle_Count == (Watch_Stream_Cycle - 1'b1))
                Watch_Stream_Switch <= (Watch_Stream_Switch_Return == 1'b1) ? 
		Watch_Stream_Switch + 1'b1 : Watch_Stream_Switch - 1'b1;
        end
    else if(DIP_SW != 4'b0010 || RESET_C == 1'b1)
        Watch_Stream_Switch <= 6'd0;

        //下位モジュールと接続するため、信号をwireで中継。
    wire [5:0] Watch_Stream_Switch_Via = Watch_Stream_Switch;

    //Watch_Stream_Switch_ReturnはWatch_Stream_Switchのカウントアップ、ダウンを制御する。
    reg Watch_Stream_Switch_Return = 1'b1;
    always @(posedge CLK)
    if(Watch_Stream_Switch == 6'd0)
        Watch_Stream_Switch_Return <= 1'b1;
    else if(Watch_Stream_Switch == 6'd31)
        Watch_Stream_Switch_Return <= 1'b0;
    else
        Watch_Stream_Switch_Return <= Watch_Stream_Switch_Return;

    //Watch_Stream_SwitchにDelayをかけたWatch_Stream_Switch_DelayXXでWatch_Green_LED_Flash_Cycleの
    //ビット（明るさ）を指定し、それを緑LEDに代入。指定ビットは時間と共に変化し、明るさを変える。
    wire [4:0] Watch_Stream_Switch_Delay01;
    wire [4:0] Watch_Stream_Switch_Delay02;
    wire [4:0] Watch_Stream_Switch_Delay03;
    wire [4:0] Watch_Stream_Switch_Delay04;
    wire [4:0] Watch_Stream_Switch_Delay05;
    wire [4:0] Watch_Stream_Switch_Delay06;
    wire [4:0] Watch_Stream_Switch_Delay07;
    wire [4:0] Watch_Stream_Switch_Delay08;
    wire [4:0] Watch_Stream_Switch_Delay09;
    wire [4:0] Watch_Stream_Switch_Delay10;
    wire [4:0] Watch_Stream_Switch_Delay11;
    wire [4:0] Watch_Stream_Switch_Delay12;
    wire [4:0] Watch_Stream_Switch_Delay13;
    wire [4:0] Watch_Stream_Switch_Delay14;
    wire [4:0] Watch_Stream_Switch_Delay15;
    assign Watch_Green_LED = {
    Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch]        ,Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay01],
    Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay02],Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay03],
    Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay04],Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay05],
    Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay06],Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay07],
    Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay08],Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay09],
    Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay10],Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay11],
    Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay12],Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay13],
    Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay14],Watch_Green_LED_Flash_Cycle[Watch_Stream_Switch_Delay15]};

endmodule

module delay #(parameter [23:0] Watch_Stream_Cycle = 24'd400_0000)
(CLK, DIP_SW, RESET_C, Watch_Stream_Cycle_Count, Watch_Stream_Switch, Watch_Delay_Out);
    input CLK;
    input RESET_C;
    input [3:0] DIP_SW;
    input [23:0] Watch_Stream_Cycle_Count;
    input [5:0] Watch_Stream_Switch;
    output [4:0] Watch_Delay_Out;

    reg [4:0] Watch_Delay_1 = 5'd0;
    reg [4:0] Watch_Delay_2 = 5'd0;
    reg [4:0] Watch_Delay_3 = 5'd0;
    reg [4:0] Watch_Delay_Out = 5'd0;
    always @(posedge CLK)
    if(DIP_SW == 4'b0010 && RESET_C == 1'b0)
        begin
            if(Watch_Stream_Cycle_Count == (Watch_Stream_Cycle - 1'b1))
            begin
                Watch_Delay_1 <= Watch_Stream_Switch;
                Watch_Delay_2 <= Watch_Delay_1;
                Watch_Delay_3 <= Watch_Delay_2;
                Watch_Delay_Out <= Watch_Delay_3;
            end
        end
    else if(DIP_SW != 4'b0010 || RESET_C == 1'b1)
    begin
        Watch_Delay_1 <= 5'd0;
        Watch_Delay_2 <= 5'd0;
        Watch_Delay_3 <= 5'd0;
        Watch_Delay_Out <= 5'd0;
    end
endmodule