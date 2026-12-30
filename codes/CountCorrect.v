always @(posedge CLK)
begin
    if(ButtonSignalOnePulse == 1)
	count <= count + 1;
end