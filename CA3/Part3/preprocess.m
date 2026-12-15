function [g, gLocal, ref] = preprocess(frame, ref, R)

gray = toGray(frame);
if isempty(ref)
    ref = mean(gray(:));
end
gray = gray - mean(gray(:)) + ref;   
g = boxMean(gray, 1); % 3x3 average against noise
gLocal = boxMean(g, R);
end

function gray = toGray(frame)
frame = double(frame);
if size(frame, 3) == 3
    gray = (frame(:, :, 1) + frame(:, :, 2) + frame(:, :, 3)) / 3;
else
    gray = frame(:, :, 1);
end
end

function out = boxMean(img, r)
[H, W] = size(img);
I = zeros(H + 1, W + 1);
I(2:end, 2:end) = cumsum(cumsum(img, 1), 2);

r1 = max(1, (1:H)' - r);    r2 = min(H, (1:H)' + r);
c1 = max(1, (1:W)  - r);    c2 = min(W, (1:W)  + r);

S = I(r2 + 1, c2 + 1) - I(r1, c2 + 1) - I(r2 + 1, c1) + I(r1, c1);
out = S ./ ((r2 - r1 + 1) * (c2 - c1 + 1));
end
