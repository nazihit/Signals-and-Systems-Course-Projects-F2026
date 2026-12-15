# CA1 · Estimation, correlation and audio playback

[Signals and Systems](../) · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

[Source](Source/) · [Assignment](Description/CA1-Assignment.pdf) · [Report · 31 pages](Report/CA1-Report.pdf)

The two estimation problems use different evidence. One fits a curve to 1,001 measured input and output pairs. The other finds the delay that best aligns a transmitted pulse with its echo.

## Run the experiments

Set MATLAB’s Current Folder to the linked part before running its scripts.

| Part | Run | What to inspect | Report pages |
| --- | --- | --- | --- |
| [1 · MATLAB basics](Source/Part1/) | `shortProblems`, `twoLinePlot` | Matrix operations, indexing and overlaid sine and cosine curves | 4–8 |
| [2 · Curve fitting](Source/Part2/) | `p2`, `p2_4_test` | Measured data and a synthetic test with known coefficients | 9–19 |
| [3 · Pulse delay](Source/Part3/) | `p3` | Correlation peak, range error and success rate as noise increases | 20–27 |
| [4 · Playback](Source/Part4/) | `p4` | The waveform and playback at 0.5× through 2× speed | 28–31 |

## Check the fitted curve

In [Part 2](Source/Part2/), the following commands reproduce the fit without opening figures.

```matlab
load('p2.mat', 'x', 'y')
[alpha, beta, gammaHat] = p2_4(x, y)
```

[The least-squares function](Source/Part2/p2_4.m) builds one column each for `x²`, `x` and the constant term. The [supplied samples](Source/Part2/p2.mat) give **y ≈ 1.0112x² + 2.0074x − 1.5018**. The [test script](Source/Part2/p2_4_test.m) repeats the fit on a known quadratic before and after adding Gaussian noise.

## Interpreting the other outputs

- [The delay estimator](Source/Part3/p3_estimate_range.m) uses cumulative sums to score each possible alignment of the rectangular pulse. With no noise, the round-trip delay is 3 µs. Multiplying by the propagation speed and dividing by two gives a one-way distance of 450 m. The [noise experiment](Source/Part3/p3.m) runs 100 trials per noise level and counts an estimate as successful when its absolute error is below 10 m.
- [The playback script](Source/Part4/p4.m) reads [voice.wav](Source/Part4/voice.wav) and writes [x.wav](Source/Part4/x.wav) at the original 48 kHz. [The helper](Source/Part4/p4_3.m) changes the playback rate in memory. The saved file contains the original samples.

**Skills practiced** · Least squares, cross-correlation, Monte Carlo simulation and audio sampling
