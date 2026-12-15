function [Blo, Bhi, ref, useSpatial] = buildModel(v, N, trim, w, minDiff, minArea, R, cameraMode)

pick = unique(round(linspace(1, v.NumFrames, N)));
N = numel(pick);
trim = min(trim, floor((N - 1) / 2));
S = zeros(v.Height, v.Width, N);

v.CurrentTime = 0;
k = 0;
ref = [];
while hasFrame(v)
    frame = readFrame(v);
    k = k + 1;
    n = find(pick == k, 1);
    if ~isempty(n)
        [S(:, :, n), ~, ref] = preprocess(frame, ref, R);
    end
end
v.CurrentTime = 0;

Ss = sortStack(S); % sorted copy (S keeps the frame order)
Blo = minFilter(Ss(:, :, trim + 1), w);
Bhi = maxFilter(Ss(:, :, N - trim), w);

if strcmp(cameraMode, 'auto')
    useSpatial = chooseMode(S, Blo, Bhi, minDiff, minArea);
else
    useSpatial = strcmp(cameraMode, 'moving');
end
fprintf('camera mode: %s\n', iif(useSpatial, 'moving', 'fixed'));
end

function s = iif(c, a, b)
if c
    s = a;
else
    s = b;
end
end

function S = sortStack(S)
% bubble sort
N = size(S, 3);
for i = 1:N-1
    for j = 1:N-i
        a = S(:, :, j);
        b = S(:, :, j + 1);
        S(:, :, j)     = min(a, b);
        S(:, :, j + 1) = max(a, b);
    end
end
end

function out = maxFilter(img, r)
% maximum of every neighborhood
[H, W] = size(img);
p = -inf(H + 2*r, W + 2*r);
p(r+1:r+H, r+1:r+W) = img;
out = -inf(H, W);
for di = 0:2*r
    for dj = 0:2*r
        out = max(out, p(1+di:H+di, 1+dj:W+dj));
    end
end
end

function out = minFilter(img, r)
% minimum of every neighborhood
[H, W] = size(img);
p = inf(H + 2*r, W + 2*r);
p(r+1:r+H, r+1:r+W) = img;
out = inf(H, W);
for di = 0:2*r
    for dj = 0:2*r
        out = min(out, p(1+di:H+di, 1+dj:W+dj));
    end
end
end

function useSpatial = chooseMode(S, Blo, Bhi, minDiff, minArea)
% Decides whether the background band can be used
N = size(S, 3);
fg = 0;
found = 0;
cx = zeros(1, N);
cy = zeros(1, N);
sz = zeros(1, N);
for n = 1:N
    D = max(max(S(:, :, n) - Bhi, Blo - S(:, :, n)), 0);
    fg = fg + mean(mean(D > minDiff)) / N;
    box = findPlane(D, [], 0, minDiff, minArea);
    if ~isempty(box)
        found = found + 1;
        cx(found) = (box(1) + box(3)) / 2;
        cy(found) = (box(2) + box(4)) / 2;
        sz(found) = max(box(3) - box(1), box(4) - box(2));
    end
end

useSpatial = fg > 0.25 || found == 0;
if found >= 2
    cx = cx(1:found);  cy = cy(1:found);  sz = sz(1:found);
    spread = max(max(cx) - min(cx), max(cy) - min(cy));
    if spread < mean(sz)
        useSpatial = true;
    end
end
end
