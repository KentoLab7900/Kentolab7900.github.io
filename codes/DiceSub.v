    //電子サイコロ用の緑LEDの点滅。サイコロの出目を16ビットの2進数で表すオマケ機能。
    //サイコロを振っている間は、左から順に緑LEDを点灯させる。人間の目には左から右へ光が移動しているように見える。
    reg [15:0] Dice_Green_LED = 16'b1000_1000_1000_1000;
    always @(posedge CLK)
    if(Dice_Run_Stop == 1'b1)
        case(Dice_Run_Mode_Flash_Exchange)
            3'd0:Dice_Green_LED <= 16'b1000_1000_1000_1000;
            3'd1:Dice_Green_LED <= 16'b0100_0100_0100_0100;
            3'd2:Dice_Green_LED <= 16'b0010_0010_0010_0010;
            3'd3:Dice_Green_LED <= 16'b0001_0001_0001_0001;
            default:Dice_Green_LED <= 16'b1000_1000_1000_1000;
        endcase
    else if(Dice_Run_Stop == 1'b0)
        Dice_Green_LED <= Dice_Count;

endmodule