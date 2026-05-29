always @ (*) begin
    if (in[0])       pos = 0; // Wenn Bit 0 eins ist
    else if (in[1])  pos = 1; // Wenn Bit 0 null und Bit 1 eins ist
    else if (in[2])  pos = 2; // Wenn Bit 0,1 null und Bit 2 eins ist
    else if (in[3])  pos = 3; // Wenn Bit 0,1,2 null und Bit 3 eins ist
    else             pos = 0; // Wenn alle null sind
end
