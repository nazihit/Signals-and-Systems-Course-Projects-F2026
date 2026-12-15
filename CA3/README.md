# Image coding and infrared video analysis

[Signals and Systems](../) · CA3 · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

Embed text in grayscale images, test a reversible pixel transform and track motion in infrared footage.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
Bit manipulation · Image reconstruction · Background estimation · Object tracking

## Three independent MATLAB experiments

1. [Part 1](Part1/main.m) encodes a short message in the low bits of selected image blocks. Clearing the low bits before measuring variance helps the encoder and decoder select the same blocks. Run `main` to see a difference image and the decoding check.
2. [Part 2](Part2/main.m) packs adjacent grayscale pixels into 16-bit words and applies XOR. Run `main` in that folder to see the original, transformed and recovered images. The script checks exact equality.
3. [Part 3](Part3/myTracker.m) estimates the background of an infrared clip and draws a bounding box around the moving object. Run `myTracker` and select a clip from [IR-Video](Part3/IR-Video/). The script writes `tracked_result.avi`.

Set the current folder to the relevant part before running it. The five supplied clips include a sequence in which the object changes size. The [recorded results](Part3/tests%20result/) include annotated videos and selected frames for each clip.
