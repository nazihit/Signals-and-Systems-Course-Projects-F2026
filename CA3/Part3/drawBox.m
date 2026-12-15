function out = drawBox(frame, box, t)
% draws a green rectangle
if size(frame, 3) == 1
    frame = cat(3, frame, frame, frame);
end
out = frame;
if isempty(box)
    return;
end

[H, W, ~] = size(out);
x1 = max(1, round(box(1)));    x2 = min(W, round(box(3)));
y1 = max(1, round(box(2)));    y2 = min(H, round(box(4)));
green = [0 255 0];

for c = 1:3
    layer = out(:, :, c);
    layer(y1:min(y1 + t - 1, y2), x1:x2) = green(c); % top
    layer(max(y2 - t + 1, y1):y2, x1:x2) = green(c); % bottom
    layer(y1:y2, x1:min(x1 + t - 1, x2)) = green(c); % left
    layer(y1:y2, max(x2 - t + 1, x1):x2) = green(c); % right
    out(:, :, c) = layer;
end
end
