function out = xorImage(img, key)

[h, w] = size(img);
if mod(w, 2) ~= 0
    error('Image width must be even.');
end

left  = uint16(img(:, 1:2:end));      % first pixel of each pair
right = uint16(img(:, 2:2:end));      % second pixel of each pair

words = bitor(bitshift(left, 8), right);   % two 8-bit pixels -> one 16-bit number
words = bitxor(words, key);

out = zeros(h, w, 'uint8');
out(:, 1:2:end) = uint8(bitshift(words, -8));   % back to two pixels
out(:, 2:2:end) = uint8(bitand(words, 255));
end
