# Image coding and infrared video analysis

[Signals and Systems](../) · CA3 · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

Embed text in grayscale images, test a reversible pixel transform and track motion in infrared footage.

**Skills practiced**  
Bit manipulation · Image reconstruction · Background estimation · Object tracking

## Three independent MATLAB experiments

1. [Part 1](Part1/main.m) encodes a short message in the low bits of selected image blocks. Clearing the low bits before measuring variance helps the encoder and decoder select the same blocks. Run `main` to see a difference image and the decoding check.
2. [Part 2](Part2/main.m) packs adjacent grayscale pixels into 16-bit words and applies XOR. Run `main` in that folder to see the original, transformed and recovered images. The script checks exact equality.
3. [Part 3](Part3/myTracker.m) estimates the background of an infrared clip and draws a bounding box around the moving object. Run `myTracker` and select a clip from [IR-Video](Part3/IR-Video/). The script writes `tracked_result.avi`.

Set the current folder to the relevant part before running it. Two example clips are included, one with changing object size. The generated videos are left out.
