clear;
clc;
close all;

N = 21; % frames used to build the background band
trim = 2; % extreme values thrown away per pixel (the plane is only in a few frames)
w = 2; % extra pixels of the band (for shaking pixels)
minDiff = 25; % smallest gray level change counted as plane
minArea = 6; % smallest pixels accepted as the plane
R = 40; % neighborhood radius used when the camera moves
lostMax = 15; % frames without plane before searching the whole image again
cameraMode = 'auto';

[file, folder] = uigetfile({'*.mp4;*.avi;*.mov;*.mkv', 'Video files'}, 'Select a video');
v = VideoReader(fullfile(folder, file));

[Blo, Bhi, ref, useSpatial] = buildModel(v, N, trim, w, minDiff, minArea, R, cameraMode);

vw = VideoWriter('tracked_result.avi');
vw.FrameRate = v.FrameRate;
open(vw);
snap = round(linspace(1, v.NumFrames, 4));

box = [];
lost = 0;
k = 0;
while hasFrame(v)
    frame = readFrame(v);
    k = k + 1;

    [g, gLocal] = preprocess(frame, ref, R);
    if useSpatial
        D = abs(g - gLocal);
    else
        D = max(max(g - Bhi, Blo - g), 0);
    end
    newBox = findPlane(D, box, lost, minDiff, minArea);

    if isempty(newBox)
        lost = lost + 1;
        if lost > lostMax
            box = [];
        end
    else
        lost = 0;
        newBox = newBox + [-2 -2 2 2];
        if isempty(box)
            box = newBox;
        else
            box = 0.6 * newBox + 0.4 * box;
        end
    end

    out = drawBox(frame, box, 2);
    image(out); axis image off; drawnow;
    writeVideo(vw, out);
    if any(k == snap)
        imwrite(out, sprintf('track_frame_%d.png', k));
    end
end
close(vw);
