function msg = decoding(img, Mapset, strategy)

    B = strategy(1);
    T = strategy(2);

    [~, idx] = selectBlocks(img, B, T);

    lsb   = double(bitand(img(idx), uint8(1))); % all LSBs in the fixed order
    nChar = floor(numel(lsb) / 5);
    vals  = reshape(lsb(1:nChar * 5), 5, nChar).' * [16; 8; 4; 2; 1];   

    codes = bin2dec(Mapset(2, :)); % numeric code of every character
    chars = [Mapset{1, :}];
    [~, pos] = ismember(vals, codes);
    text = chars(pos);

    stop = find(text == ';', 1);                  
    if isempty(stop)
        warning('Terminator ";" was not found; the output may be corrupted.');
        msg = text;
    else
        msg = text(1:stop - 1);
    end

    fprintf('Decoded message: %s\n', msg);
end
