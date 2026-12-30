always @(posedge CLK)
    Second <= (Second < 1_0000_0000 - 1) ? Second + 1 : 0;

always @(Second)
    if(Second == 0)
	Seconds <= (Seconds < 60 - 1) ? Seconds + 1 : 0;

always @(Seconds)
    if(Seconds == 0)
	Minutes <= (Minutes < 60 - 1) ? Minutes + 1 : 0;

always @(Minutes)
    if(Minutes == 0)
	Hours <= (Hours < 24 - 1) ? Hours + 1 : 0;