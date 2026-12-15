function out = coding(msg, img, Mapset, strategy)

    if nargin < 4
        strategy = [5 1000]; % default block size and variance threshold
    end
    B = strategy(1);
    T = strategy(2);

    if ~isa(img, 'uint8') || ndims(img) ~= 2
        error('The image must be a 2-D grayscale image of class uint8.');
    end

    msg = char(msg(:).');
    semi = find(msg == ';');
    if isempty(semi)
        msg(end + 1) = ';'; % terminator marks the end of the message
    elseif semi(1) ~= numel(msg) || numel(semi) > 1
        error('The character ";" is only allowed at the end of the message.');
    end
    [found, loc] = ismember(msg, [Mapset{1, :}]);
    if ~all(found)
        error('The message contains characters that are not in Mapset.');
    end

    bits = [Mapset{2, loc}];                
    bits = uint8(bits - '0');               

    [~, idx] = selectBlocks(img, B, T);
    if numel(bits) > numel(idx)
        error('Message is too long: %d bits needed, but the selected blocks only hold %d bits.', ...
              numel(bits), numel(idx));
    end

    % put every bit in the LSB
    out = img;
    pos = idx(1:numel(bits));
    out(pos) = bitor(bitand(out(pos), uint8(254)), bits(:));
end
