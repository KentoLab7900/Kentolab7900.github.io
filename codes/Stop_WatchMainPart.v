parameter [20:0] Chattering_Removal_Cycle = 21'd200_0000;
reg [20:0] Watch_Chattering_Removal = 21'd0;
always @(posedge CLK)
begin
    if(BTN_U == 1'b1 && Watch_Chattering_Removal < Chattering_Removal_Cycle)
        Watch_Chattering_Removal <= Watch_Chattering_Removal + 1'b1;
    else if(BTN_U == 1'b0 && Watch_Chattering_Removal == Chattering_Removal_Cycle)
        Watch_Chattering_Removal <= 21'd0;
end

reg Watch_Run_Stop = 1'b0;
always @(posedge CLK)
begin
    if(BTN_U == 1'b1 && Watch_Chattering_Removal == (Chattering_Removal_Cycle - 1'b1))
        Watch_Run_Stop <= ~Watch_Run_Stop;
end