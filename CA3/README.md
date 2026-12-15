# CA3 · Image coding and infrared video analysis

[Signals and Systems](../) · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

[Source](Source/) · [Assignment](Description/CA3-Assignment.pdf) · [Report · 31 pages](Report/CA3-Report.pdf) · [Recorded results](Report/Results/)

The first experiment stores a message by changing 15 pixels. The second transforms every pair of pixels and recovers the image exactly. The third looks for motion across video frames.

## Two experiments on the same photograph

In MATLAB, set the Current Folder to the part you want to run. Both parts have their own `main.m` and local copy of `img.jpg`.

| Part | Entry point | Recorded output | Report pages |
| --- | --- | --- | --- |
| [1 · Embed and recover text](Source/Part1/) | [`main`](Source/Part1/main.m) | [Original, encoded and difference images](Report/Results/Part1/fig_compare.png) | 3–15 |
| [2 · Reverse a pixel transform](Source/Part2/) | [`main`](Source/Part2/main.m) | [Original, transformed and recovered images](Report/Results/Part2/fig_part2.png) | 16–20 |

**Part 1.** The [encoder](Source/Part1/coding.m) writes five bits per character, including the terminator in `signal;`. Of the 35 selected pixels, 20 already hold the required bit. The other 15 change by one gray level each. The [block selector](Source/Part1/selectBlocks.m) clears the lowest bit before measuring variance, so the [decoder](Source/Part1/decoding.m) can find the same 5 × 5 blocks after encoding. The script prints `Decoding test passed.` on success.

**Part 2.** [xorImage.m](Source/Part2/xorImage.m) combines two adjacent grayscale pixels into one 16-bit word. Applying XOR twice with the same key restores the original values. The script checks equality across the whole image. A replacement image needs an even width.

## Track motion in five infrared clips

Open [Part 3](Source/Part3/), run [`myTracker`](Source/Part3/myTracker.m) and select an input below. Report pages 21–31 cover the background model, detection and annotated frames.

| Input | Frames | Submitted output |
| --- | ---: | --- |
| [1-1](Source/Part3/IR-Video/1-1.mp4) | 344 | [Video and snapshots](Report/Results/Part3/1-1/) |
| [1-2](Source/Part3/IR-Video/1-2.mp4) | 768 | [Video and snapshots](Report/Results/Part3/1-2/) |
| [2-1](Source/Part3/IR-Video/2-1.mp4) | 529 | [Video and snapshots](Report/Results/Part3/2-1/) |
| [2-2](Source/Part3/IR-Video/2-2.mp4) | 742 | [Video and snapshots](Report/Results/Part3/2-2/) |
| [2-3 · Variable size](Source/Part3/IR-Video/2-3_VariableSize.mp4) | 772 | [Video and snapshots](Report/Results/Part3/2-3_VariableSize/) |

[buildModel.m](Source/Part3/buildModel.m) samples 21 frames to estimate the background and select a fixed- or moving-camera strategy. [findPlane.m](Source/Part3/findPlane.m) groups nearby foreground pixels and uses the last bounding box to narrow the search.

Each run writes `tracked_result.avi` and four `track_frame_*.png` snapshots into the current folder. Move your new results before running another clip if you want to keep them. The [submitted examples](Report/Results/Part3/) are grouped by input name.

**Skills practiced** · Bit manipulation, image reconstruction, background estimation and object tracking
