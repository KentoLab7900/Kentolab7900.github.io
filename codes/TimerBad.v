always @(posedge CLK) begin
    if (Second < 100_000_000 - 1)
        Second <= Second + 1;
    else begin
        Second <= 0;

        if (Seconds < 59)
            Seconds <= Seconds + 1;
        else begin
            Seconds <= 0;

            if (Minutes < 59)
                Minutes <= Minutes + 1;
            else begin
                Minutes <= 0;

                if (Hours < 23)
                    Hours <= Hours + 1;
                else
                    Hours <= 0;
            end
        end
    end
end