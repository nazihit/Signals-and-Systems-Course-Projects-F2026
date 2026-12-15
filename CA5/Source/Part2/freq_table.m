function freqs = freq_table(rate)
% frequencies (Hz) used for each bit rate , 2^rate frequencies in 1..49 Hz

switch rate
    case 1
        freqs = [12 37];
    case 2
        freqs = [5 16 27 38];
    case 3
        freqs = 4:6:46;
    case 4
        freqs = 2:3:47;
    case 5
        freqs = 9:1:40;
end

end
