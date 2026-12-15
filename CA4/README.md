# CA4 · Amplitude coding and classifier evaluation

[Signals and Systems](../) · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

[Source](Source/) · [Assignment](Description/CA4-Assignment.pdf) · [Report · 28 pages](Report/CA4-Report.pdf)

Part 1 measures how often a complete message survives noise. Part 2 evaluates a linear support vector machine on training and held-out data. The two experiments run independently.

## Part 1 · Recover text from amplitudes

Set MATLAB’s Current Folder to [Part 1](Source/Part1/) and run [`Q4`](Source/Part1/Q4.m). The [character map](Source/Part1/Mapset.mat) is included. [`Q1`](Source/Part1/Q1.m) rebuilds it if needed.

```matlab
msg = 'signal';
wave = coding_amp(msg, 3);
recovered = decoding_amp(wave, 3)
```

Each character takes five bits. With three bits per symbol, the [encoder](Source/Part1/coding_amp.m) sends the 30-bit message in ten one-second intervals. The [decoder](Source/Part1/decoding_amp.m) correlates each interval with a reference sine wave and rounds the result to one of eight amplitude levels. The expected output is `signal`.

| Scripts | Experiment | Report pages |
| --- | --- | --- |
| `Q1`–`Q4` | Build the alphabet, inspect the amplitudes for `bc` and decode `signal` at three rates. | 3–10 |
| `Q5`–`Q7` | Inspect Gaussian samples, add noise and measure the fraction of complete messages recovered. | 10–16 |
| [`Q8`](Source/Part1/Q8.m) | Search 41 noise variances with 200 trials per rate and variance. | 16–18 |

The submitted run on page 17 reached the 95% recovery target through noise variances of **1.5849**, **0.15849** and **0.031623** at one, two and three bits per symbol, respectively. The script stops counting at the first value below 95%. Random draws affect the exact cutoff. Pages 18–19 cover the remaining analysis questions.

## Part 2 · Evaluate a linear SVM

Open [Part 2](Source/Part2/) in MATLAB with Statistics and Machine Learning Toolbox. This folder has a different `Q1.m`.

1. Run [`Q1`](Source/Part2/Q1.m) to read the tables and open Classification Learner.
2. Open the [saved session](Source/Part2/ClassificationLearnerSession.mat) or train a linear SVM using the first six columns of [the training table](Source/Part2/diabetes-training.csv) as predictors and `label` as the response. For Question 2, use Feature Selection in the app to train with one predictor at a time. See pages 20–26 for the setup and comparison.
3. Export the model with all six predictors to the workspace as **`TrainedModel`**. Run [`Q3`](Source/Part2/Q3.m) and [`Q4`](Source/Part2/Q4.m) in the same workspace. Running `Q1` again clears the exported model.

| Evaluation | Correct predictions in the report | Accuracy | Page |
| --- | ---: | ---: | ---: |
| Training | 465 of 600 | 77.5% | 27 |
| [Held-out validation](Source/Part2/diabetes-validation.csv) | 78 of 100 | 78% | 28 |

**Skills practiced** · Amplitude modulation, correlation decoding, noise simulation and classifier evaluation
