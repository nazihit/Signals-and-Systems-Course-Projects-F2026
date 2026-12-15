# Amplitude coding and classifier evaluation

[Signals and Systems](../) · CA4 · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

Measure recovery under increasing noise and compare a linear classifier on training and validation data.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
Amplitude modulation · Correlation decoding · Noise analysis · SVM validation

## Message recovery in noise

From [Part 1](Part1/), run the following MATLAB scripts.

```matlab
Q1
Q4
Q8
```

`Q1` stores a five-bit character map in `Mapset.mat`. [The encoder](Part1/coding_amp.m) maps groups of bits to amplitude levels. [The decoder](Part1/decoding_amp.m) correlates each one-second interval with a reference sinusoid and rounds to the nearest level. `Q4` checks the word `signal` at three rates. `Q8` estimates the noise variance at which correct recovery drops below 95%.

## Separate classification exercise

From [Part 2](Part2/), run `Q1` to load the training and validation tables and open Classification Learner. Train a linear SVM using the six predictors and `label` as the response. Export the model to the workspace as `TrainedModel`. Run `Q3` and `Q4` in that session to compare training and held-out accuracy using the same prediction function.

The [saved Classification Learner session](Part2/ClassificationLearnerSession.mat) accompanies the training and validation data.
