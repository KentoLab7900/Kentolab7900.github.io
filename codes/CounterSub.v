    //以下の記述はカウンタ用のオマケ機能。カウントアップすると緑LEDが左から右へと順番に光り、
    //カウントダウンすると右から左へと順番に光る。
    //光は0.85秒(Counter_Flash_Switch * Counter_Flash_Cycle)で点滅が完了する。
    //その間にボタンを連打すると点滅する光はドンドン追加される。
    //0.85秒の間に人間が連打する回数は8回位だろうと想定し、
    //光を制御する変数はCounter_Green_LED_BTN_U_1～Counter_Green_LED_BTN_U_8までの8個準備する。
    //マイナス方向も8個準備し、変数は全部で16個準備。
    reg [3:0] Counter_BTN_U_Count = 4'd0;
    always @(posedge Counter_BTN_U_One_Pulse)
    Counter_BTN_U_Count <= (Counter_BTN_U_Count < 4'd8) ? Counter_BTN_U_Count + 1'b1 : 4'd1;

    wire [3:0] Counter_BTN_U_Count_Via = Counter_BTN_U_Count;

    reg [3:0] Counter_BTN_D_Count = 4'd0;
    always @(posedge Counter_BTN_D_One_Pulse)
    Counter_BTN_D_Count <= (Counter_BTN_D_Count < 4'd8) ? Counter_BTN_D_Count + 1'b1 : 4'd1;

    wire [3:0] Counter_BTN_D_Count_Via = Counter_BTN_D_Count;

    Counter_Green_LED_BTN_U #(.Counter_BTN_U_Check(4'd1)) Count_Up1(.CLK(CLK), 
    .Counter_BTN_U_Count(Counter_BTN_U_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_U_1));
    Counter_Green_LED_BTN_U #(.Counter_BTN_U_Check(4'd2)) Count_Up2(.CLK(CLK), 
    .Counter_BTN_U_Count(Counter_BTN_U_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_U_2));
    Counter_Green_LED_BTN_U #(.Counter_BTN_U_Check(4'd3)) Count_Up3(.CLK(CLK), 
    .Counter_BTN_U_Count(Counter_BTN_U_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_U_3));
    Counter_Green_LED_BTN_U #(.Counter_BTN_U_Check(4'd4)) Count_Up4(.CLK(CLK), 
    .Counter_BTN_U_Count(Counter_BTN_U_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_U_4));
    Counter_Green_LED_BTN_U #(.Counter_BTN_U_Check(4'd5)) Count_Up5(.CLK(CLK), 
    .Counter_BTN_U_Count(Counter_BTN_U_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_U_5));
    Counter_Green_LED_BTN_U #(.Counter_BTN_U_Check(4'd6)) Count_Up6(.CLK(CLK), 
    .Counter_BTN_U_Count(Counter_BTN_U_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_U_6));
    Counter_Green_LED_BTN_U #(.Counter_BTN_U_Check(4'd7)) Count_Up7(.CLK(CLK), 
    .Counter_BTN_U_Count(Counter_BTN_U_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_U_7));
    Counter_Green_LED_BTN_U #(.Counter_BTN_U_Check(4'd8)) Count_Up8(.CLK(CLK), 
    .Counter_BTN_U_Count(Counter_BTN_U_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_U_8));
    Counter_Green_LED_BTN_D #(.Counter_BTN_D_Check(4'd1)) Count_Down1(.CLK(CLK), 
    .Counter_BTN_D_Count(Counter_BTN_D_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_D_1));
    Counter_Green_LED_BTN_D #(.Counter_BTN_D_Check(4'd2)) Count_Down2(.CLK(CLK), 
    .Counter_BTN_D_Count(Counter_BTN_D_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_D_2));
    Counter_Green_LED_BTN_D #(.Counter_BTN_D_Check(4'd3)) Count_Down3(.CLK(CLK), 
    .Counter_BTN_D_Count(Counter_BTN_D_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_D_3));
    Counter_Green_LED_BTN_D #(.Counter_BTN_D_Check(4'd4)) Count_Down4(.CLK(CLK), 
    .Counter_BTN_D_Count(Counter_BTN_D_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_D_4));
    Counter_Green_LED_BTN_D #(.Counter_BTN_D_Check(4'd5)) Count_Down5(.CLK(CLK), 
    .Counter_BTN_D_Count(Counter_BTN_D_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_D_5));
    Counter_Green_LED_BTN_D #(.Counter_BTN_D_Check(4'd6)) Count_Down6(.CLK(CLK), 
    .Counter_BTN_D_Count(Counter_BTN_D_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_D_6));
    Counter_Green_LED_BTN_D #(.Counter_BTN_D_Check(4'd7)) Count_Down7(.CLK(CLK), 
    .Counter_BTN_D_Count(Counter_BTN_D_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_D_7));
    Counter_Green_LED_BTN_D #(.Counter_BTN_D_Check(4'd8)) Count_Down8(.CLK(CLK), 
    .Counter_BTN_D_Count(Counter_BTN_D_Count_Via), .Counter_Green_LED_Out(Counter_Green_LED_BTN_D_8));

    wire [15:0] Counter_Green_LED_BTN_U_1;
    wire [15:0] Counter_Green_LED_BTN_U_2;
    wire [15:0] Counter_Green_LED_BTN_U_3;
    wire [15:0] Counter_Green_LED_BTN_U_4;
    wire [15:0] Counter_Green_LED_BTN_U_5;
    wire [15:0] Counter_Green_LED_BTN_U_6;
    wire [15:0] Counter_Green_LED_BTN_U_7;
    wire [15:0] Counter_Green_LED_BTN_U_8;
    wire [15:0] Counter_Green_LED_BTN_D_1;
    wire [15:0] Counter_Green_LED_BTN_D_2;
    wire [15:0] Counter_Green_LED_BTN_D_3;
    wire [15:0] Counter_Green_LED_BTN_D_4;
    wire [15:0] Counter_Green_LED_BTN_D_5;
    wire [15:0] Counter_Green_LED_BTN_D_6;
    wire [15:0] Counter_Green_LED_BTN_D_7;
    wire [15:0] Counter_Green_LED_BTN_D_8;

    //点滅する光はorで重ねる。プラス方向の光とマイナス方向は交差するように見える。
    assign Counter_Green_LED =
    Counter_Green_LED_BTN_U_1 | Counter_Green_LED_BTN_U_2 | Counter_Green_LED_BTN_U_3 |Counter_Green_LED_BTN_U_4 |
    Counter_Green_LED_BTN_U_5 | Counter_Green_LED_BTN_U_6 | Counter_Green_LED_BTN_U_7 |Counter_Green_LED_BTN_U_8 |
    Counter_Green_LED_BTN_D_1 | Counter_Green_LED_BTN_D_2 | Counter_Green_LED_BTN_D_3 |Counter_Green_LED_BTN_D_4 |
    Counter_Green_LED_BTN_D_5 | Counter_Green_LED_BTN_D_6 | Counter_Green_LED_BTN_D_7 |Counter_Green_LED_BTN_D_8;

endmodule

module Counter_Green_LED_BTN_U
    #(parameter [22:0] Counter_Flash_Switch = 23'd500_0000, [3:0] Counter_BTN_U_Check = 4'd1)
    (CLK, Counter_BTN_U_Count, Counter_Green_LED_Out);
    input CLK;
    input [3:0] Counter_BTN_U_Count;
    output [15:0] Counter_Green_LED_Out;

    reg[26:0] Counter_Flash_BTN_U_Count1 = 27'd0;
    always @(posedge CLK)
    if(Counter_BTN_U_Count == Counter_BTN_U_Check)
        begin
            if(Counter_Flash_BTN_U_Exchange < 5'd17)
                Counter_Flash_BTN_U_Count1 <= (Counter_Flash_BTN_U_Count1 < (Counter_Flash_Switch - 1'b1)) ? 
    		Counter_Flash_BTN_U_Count1 + 1'b1 : 27'd1;
        end
    else if(Counter_BTN_U_Count != Counter_BTN_U_Check)
    begin
        if(Counter_Flash_BTN_U_Exchange < 5'd17)
            begin
                if(27'd0 < Counter_Flash_BTN_U_Count1)
                    Counter_Flash_BTN_U_Count1 <= 
	            (Counter_Flash_BTN_U_Count1 < (Counter_Flash_Switch - 1'b1)) ? 
		    Counter_Flash_BTN_U_Count1 + 1'b1 : 27'd1;
            end
        else if(Counter_Flash_BTN_U_Exchange == 5'd17)
            Counter_Flash_BTN_U_Count1 <= 27'd0;
    end

    reg [4:0] Counter_Flash_BTN_U_Exchange = 5'd0;
    always @(posedge CLK)
    if(Counter_BTN_U_Count == Counter_BTN_U_Check)
        begin
            if(Counter_Flash_BTN_U_Count1 == (Counter_Flash_Switch - 1'b1))
                if(Counter_Flash_BTN_U_Exchange < 5'd17)
                    Counter_Flash_BTN_U_Exchange <= Counter_Flash_BTN_U_Exchange + 1'b1;
        end
    else if(Counter_BTN_U_Count != Counter_BTN_U_Check)
        if(Counter_Flash_BTN_U_Count1 == (Counter_Flash_Switch - 1'b1))
            begin
                if(Counter_Flash_BTN_U_Exchange < 5'd17)
                    Counter_Flash_BTN_U_Exchange <= Counter_Flash_BTN_U_Exchange + 1'b1;
            end
        else if(Counter_Flash_BTN_U_Count1 == 27'd0)
            Counter_Flash_BTN_U_Exchange <= 5'd0;

    reg [15:0] Counter_Green_LED_Out = 16'b0000_0000_0000_0000;
    always @(posedge CLK)
    if(Counter_Flash_BTN_U_Count1 == (Counter_Flash_Switch - 1'b1))
        if(Counter_Flash_BTN_U_Exchange == 5'd0)
            Counter_Green_LED_Out <= 16'b1000_0000_0000_0000;
        else if(5'd0 < Counter_Flash_BTN_U_Exchange)
            Counter_Green_LED_Out <= Counter_Green_LED_Out >> 1'b1;
            
endmodule

module Counter_Green_LED_BTN_D
    #(parameter [22:0] Counter_Flash_Switch = 23'd500_0000, [3:0] Counter_BTN_D_Check = 4'd1)
    (CLK, Counter_BTN_D_Count, Counter_Green_LED_Out);
    input CLK;
    input [3:0] Counter_BTN_D_Count;
    output [15:0] Counter_Green_LED_Out;

    reg[26:0] Counter_Flash_BTN_D_Count1 = 27'd0;
    always @(posedge CLK)
    if(Counter_BTN_D_Count == Counter_BTN_D_Check)
        begin
            if(Counter_Flash_BTN_D_Exchange < 5'd17)
                Counter_Flash_BTN_D_Count1 <= (Counter_Flash_BTN_D_Count1 < (Counter_Flash_Switch - 1'b1)) ? 
		Counter_Flash_BTN_D_Count1 + 1'b1 : 27'd1;
        end
    else if(Counter_BTN_D_Count != Counter_BTN_D_Check)
    begin
        if(Counter_Flash_BTN_D_Exchange < 5'd17)
            begin
                if(27'd0 < Counter_Flash_BTN_D_Count1)
                    Counter_Flash_BTN_D_Count1 <= (Counter_Flash_BTN_D_Count1 < (Counter_Flash_Switch - 1'b1)) ? 
		    Counter_Flash_BTN_D_Count1 + 1'b1 : 27'd1;
            end
        else if(Counter_Flash_BTN_D_Exchange == 5'd17)
            Counter_Flash_BTN_D_Count1 <= 27'd0;
    end

    reg [4:0] Counter_Flash_BTN_D_Exchange = 5'd0;
    always @(posedge CLK)
    if(Counter_BTN_D_Count == Counter_BTN_D_Check)
        begin
            if(Counter_Flash_BTN_D_Count1 == (Counter_Flash_Switch - 1'b1))
                if(Counter_Flash_BTN_D_Exchange < 5'd17)
                    Counter_Flash_BTN_D_Exchange <= Counter_Flash_BTN_D_Exchange + 1'b1;
        end
    else if(Counter_BTN_D_Count != Counter_BTN_D_Check)
        if(Counter_Flash_BTN_D_Count1 == (Counter_Flash_Switch - 1'b1))
            begin
                if(Counter_Flash_BTN_D_Exchange < 5'd17)
                    Counter_Flash_BTN_D_Exchange <= Counter_Flash_BTN_D_Exchange + 1'b1;
            end
        else if(Counter_Flash_BTN_D_Count1 == 27'd0)
            Counter_Flash_BTN_D_Exchange <= 5'd0;

    reg [15:0] Counter_Green_LED_Out = 16'b0000_0000_0000_0000;
    always @(posedge CLK)
    if(Counter_Flash_BTN_D_Count1 == (Counter_Flash_Switch - 1'b1))
        if(Counter_Flash_BTN_D_Exchange == 5'd0)
            Counter_Green_LED_Out <= 16'b0000_0000_0000_0001;
        else if(5'd0 < Counter_Flash_BTN_D_Exchange)
            Counter_Green_LED_Out <= Counter_Green_LED_Out << 1'b1;
            
endmodule