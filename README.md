# Signals and Systems

**University of Tehran** · Fall 2026 (پاییز ۱۴۰۵)

Five MATLAB projects cover parameter estimation, image processing and digital communication.

## Computer assignments

| Assignment | Focus | Materials |
| --- | --- | --- |
| [CA1 · Estimation and audio](CA1/) | Fit a quadratic response, estimate pulse delay in noise and vary audio playback speed. | [Assignment](CA1/Assignment.pdf) · [Report](CA1/Report.pdf) |
| [CA2 · Visual recognition](CA2/) | Recognize characters in images and find rotated or scaled chips on a circuit board. | [Assignment](CA2/Assignment.pdf) · [Report](CA2/Report.pdf) |
| [CA3 · Image coding and infrared video](CA3/) | Embed text in grayscale images, test a reversible pixel transform and track motion in infrared footage. | [Assignment](CA3/Assignment.pdf) · [Report](CA3/Report.pdf) |
| [CA4 · Amplitude coding and classification](CA4/) | Measure recovery under increasing noise and compare a linear classifier on training and validation data. | [Assignment](CA4/Assignment.pdf) · [Report](CA4/Report.pdf) |
| [CA5 · Fourier analysis and frequency coding](CA5/) | Recover text from tones and compare two symbol rates over repeated noisy trials. | [Assignment](CA5/Assignment.pdf) · [Report](CA5/Report.pdf) |

## Where to start

[Locate a chip on a circuit board](CA2/Part5/Output.png) using a rotated and scaled template, or compare the [amplitude decoder](CA4/Part1/decoding_amp.m) with the [frequency decoder](CA5/Part2/freq_decoding.m) under noise.

## Running the examples

Open each part as the current MATLAB folder. Several parts reuse names such as `Q1.m` or `main.m` and read data from the working directory.

Image exercises use the Image Processing Toolbox. The classification exercise uses Classification Learner from Statistics and Machine Learning Toolbox. The scripts with file pickers need an interactive MATLAB session.
