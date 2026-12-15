function box = findPlane(D, prevBox, lost, minDiff, minArea)

[H, W] = size(D);
x0 = 0;
y0 = 0;
if ~isempty(prevBox)
    bw = prevBox(3) - prevBox(1);
    bh = prevBox(4) - prevBox(2);
    mx = max(20, bw) * (1 + lost);
    my = max(20, bh) * (1 + lost);
    wx1 = max(1, floor(prevBox(1) - mx));    wx2 = min(W, ceil(prevBox(3) + mx));
    wy1 = max(1, floor(prevBox(2) - my));    wy2 = min(H, ceil(prevBox(4) + my));
    D = D(wy1:wy2, wx1:wx2);
    x0 = wx1 - 1;
    y0 = wy1 - 1;
end

t = max(isodataThreshold(D), minDiff);
mask = closeMask(D > t, 2);
stats = labelComponents(mask);

box = [];
if isempty(stats)
    return;
end
stats = stats(stats(:, 1) >= minArea, :); % remove tiny blobs
if isempty(stats)
    return;
end

if isempty(prevBox)
    [~, i] = max(stats(:, 1)); % biggest blob is plane
else
    cx = (stats(:, 2) + stats(:, 4)) / 2 + x0;
    cy = (stats(:, 3) + stats(:, 5)) / 2 + y0;
    d = sqrt((cx - (prevBox(1) + prevBox(3)) / 2).^2 + (cy - (prevBox(2) + prevBox(4)) / 2).^2);
    s = max([20, bw, bh]);
    [~, i] = max(stats(:, 1) ./ (1 + d / s));
end
box = [stats(i, 2) + x0, stats(i, 3) + y0, stats(i, 4) + x0, stats(i, 5) + y0];
end

function t = isodataThreshold(D)
t = mean(D(:));
for it = 1:50
    hi = D(D > t);
    lo = D(D <= t);
    if isempty(hi) || isempty(lo)
        break;
    end
    tNew = (mean(hi) + mean(lo)) / 2;
    if abs(tNew - t) < 0.5
        t = tNew;
        break;
    end
    t = tNew;
end
end

function out = closeMask(mask, r)
[H, W] = size(mask);

p = false(H + 2*r, W + 2*r);
p(r+1:r+H, r+1:r+W) = mask;
d = false(H, W);
for di = 0:2*r
    for dj = 0:2*r
        d = d | p(1+di:H+di, 1+dj:W+dj);
    end
end

p = true(H + 2*r, W + 2*r);
p(r+1:r+H, r+1:r+W) = d;
out = true(H, W);
for di = 0:2*r
    for dj = 0:2*r
        out = out & p(1+di:H+di, 1+dj:W+dj);
    end
end
end

function stats = labelComponents(mask)
% connected components
[H, W] = size(mask);
L = zeros(H, W);
idx = find(mask);
stats = zeros(0, 5);
stack = zeros(numel(idx), 1);
n = 0;

for q = 1:numel(idx)
    p = idx(q);
    if L(p) ~= 0
        continue;
    end
    n = n + 1;
    L(p) = n;
    top = 1;
    stack(1) = p;
    area = 0;  xmin = inf;  ymin = inf;  xmax = 0;  ymax = 0;

    while top > 0
        cur = stack(top);
        top = top - 1;
        r = mod(cur - 1, H) + 1;
        c = (cur - r) / H + 1;

        area = area + 1;
        xmin = min(xmin, c);  xmax = max(xmax, c);
        ymin = min(ymin, r);  ymax = max(ymax, r);

        for dr = -1:1
            for dc = -1:1
                rr = r + dr;
                cc = c + dc;
                if rr >= 1 && rr <= H && cc >= 1 && cc <= W && mask(rr, cc) && L(rr, cc) == 0
                    L(rr, cc) = n;
                    top = top + 1;
                    stack(top) = rr + (cc - 1) * H;
                end
            end
        end
    end
    stats(n, :) = [area xmin ymin xmax ymax];
end
end
