always @(posedge CLK)
begin
    if(ButtonSignal == 1)
	count <= count + 1;
end