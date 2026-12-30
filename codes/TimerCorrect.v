always @(posedge CLK)
    Second <= (Second < 1_0000_0000 - 1) ? Second + 1 : 0;

always @(posedge CLK)
    if(Second == 1_0000_0000 - 1)
        Day <= (Day < (86400 - 1)) ? Day + 1 : 0;

wire [4:0] Hours = Day / 3600;
wire [5:0] Minutes = (Day % 3600) / 60;
wire [5:0] Seconds = Day % 60;