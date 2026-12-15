# Fourier analysis and frequency-coded text

[Signals and Systems](../) · CA5 · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

[Part 1](Part1/) compares the spectra of separated and closely spaced tones. Run `Q0`, `Q1` and `Q2` to inspect frequency resolution, magnitude and phase.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
FFT analysis · Frequency resolution · Frequency-shift keying · Monte Carlo simulation

## Decode a message with the FFT

From [Part 2](Part2/), run the following in MATLAB.

```matlab
Q1
Q4
Q7
```

The first script creates `Mapset.mat`. [freq_coding.m](Part2/freq_coding.m) selects a tone for each group of bits. [freq_decoding.m](Part2/freq_decoding.m) takes the FFT of each 100-sample interval and chooses the strongest candidate frequency.

`Q4` checks recovery of `signal` at one and five bits per symbol. `Q7` runs 200 trials per noise level and compares the rates against a 95% recovery target. See [the frequency table](Part2/freq_table.m) for the two-tone and 32-tone alphabets.
