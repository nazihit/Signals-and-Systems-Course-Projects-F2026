# Signal estimation, correlation and playback

[Signals and Systems](../) · CA1 · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

The exercises move from array operations and plotting to fitting a measured response, estimating a time delay and changing audio playback speed.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
Least squares · Cross-correlation · Noise simulation · Audio sampling

## Fit a measured system

```matlab
cd Part2
p2
p2_4_test
```

[p2.m](Part2/p2.m) loads `x` and `y` from `p2.mat`. [p2_4.m](Part2/p2_4.m) fits `y ≈ αx² + βx + γ` by least squares. The test compares the estimated curve with known synthetic data, including a noisy case.

## Other experiments

- [Part 1](Part1/) covers scalar, vector and matrix operations and plotting.
- [Part 3](Part3/p3.m) estimates a pulse delay from the correlation peak and plots range error and success rate as noise increases.
- [Part 4](Part4/p4.m) reads `voice.wav`, writes `x.wav` and plays the samples at different speeds. Compare the [source recording](Part4/voice.wav) with the [saved result](Part4/x.wav).
