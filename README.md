# Signals and Systems

**University of Tehran** · Fall 2026 (پاییز ۱۴۰۵) · MATLAB

How do you find a short pulse in noise, locate a chip on a circuit board or recover a message from a waveform? These five assignments use correlation, image processing and Fourier analysis to answer those questions.

## Projects

| Project | Experiment | Materials |
| --- | --- | --- |
| [CA1 · Estimation and audio](CA1/) | Fit a quadratic response, measure a pulse delay and change playback speed. | [Source](CA1/Source/) · [Brief](CA1/Description/CA1-Assignment.pdf) · [Report](CA1/Report/CA1-Report.pdf) |
| [CA2 · Template matching](CA2/) | Read Latin and Persian plates, track vehicles and locate chips at different scales and orientations. | [Source](CA2/Source/) · [Brief](CA2/Description/CA2-Assignment.pdf) · [Report](CA2/Report/CA2-Report.pdf) |
| [CA3 · Image coding and tracking](CA3/) | Hide a message in a grayscale image, reverse an XOR transform and track motion in infrared video. | [Source](CA3/Source/) · [Brief](CA3/Description/CA3-Assignment.pdf) · [Report](CA3/Report/CA3-Report.pdf) |
| [CA4 · Amplitude coding and classification](CA4/) | Decode noisy signals by correlation and evaluate a linear SVM on held-out data. | [Source](CA4/Source/) · [Brief](CA4/Description/CA4-Assignment.pdf) · [Report](CA4/Report/CA4-Report.pdf) |
| [CA5 · Fourier analysis and frequency coding](CA5/) | Resolve nearby tones and recover text by identifying the strongest frequency in each interval. | [Source](CA5/Source/) · [Brief](CA5/Description/CA5-Assignment.pdf) · [Report](CA5/Report/CA5-Report.pdf) |

## Explore the results

- **Find the three chips.** The [board image](CA2/Report/Results/Part5/Output.png) shows two upright matches and a third rotated by 180°.
- **Follow a moving object.** Compare the [variable-size clip](CA3/Source/Part3/IR-Video/2-3_VariableSize.mp4) with its [annotated frames and video](CA3/Report/Results/Part3/2-3_VariableSize/).
- **Send the same word two ways.** The [amplitude decoder](CA4/Source/Part1/decoding_amp.m) measures the strength of a reference wave. The [frequency decoder](CA5/Source/Part2/freq_decoding.m) selects a tone. Both recover `signal` in the noise-free examples.

## Run a first example

From the repository root in MATLAB, run the frequency decoder with the included character map.

```matlab
cd CA5/Source/Part2
Q4
```

The Command Window should show `signal` at both 1 and 5 bits per symbol. Each project guide lists the other entry points and the corresponding pages in the original Persian report.

Set the **Current Folder** to one part at a time. Several parts use names such as `main.m`, `Q1.m` and `Q4.m` for different tasks and read local files by name. Avoid adding the whole repository to the MATLAB path.

The recognition exercises use Image Processing Toolbox. The classifier uses Classification Learner from Statistics and Machine Learning Toolbox. File pickers, plots and audio playback need an interactive session.
