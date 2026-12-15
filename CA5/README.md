# CA5 · Fourier analysis and frequency-coded text

[Signals and Systems](../) · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

[Source](Source/) · [Assignment](Description/CA5-Assignment.pdf) · [Report · 29 pages](Report/CA5-Report.pdf)

A one-second observation gives a 1 Hz spacing between FFT bins. The first experiment shows what that means for nearby tones. The second uses integer-frequency tones to transmit text and recover it in noise.

## Part 1 · Read a spectrum

Set MATLAB’s Current Folder to [Part 1](Source/Part1/). Each script runs independently.

| Script | What to look for | Report pages |
| --- | --- | --- |
| [`Q0`](Source/Part1/Q0.m) | Compare 5 and 8 Hz with 5 and 5.1 Hz. The closer pair falls within one bin spacing. | 3–5 |
| [`Q1`](Source/Part1/Q1.m) | Locate the two peaks of a 5 Hz cosine at −5 and +5 Hz. | 6–8 |
| [`Q2`](Source/Part1/Q2.m) | Inspect the magnitude and phase of a 15 Hz cosine shifted by π/4. | 9–13 |

## Part 2 · Send the word `signal`

Switch to [Part 2](Source/Part2/). Run [`Q4`](Source/Part2/Q4.m) for both rates, or try five bits per symbol directly.

```matlab
wave = freq_coding('signal', 5);
recovered = freq_decoding(wave, 5)
```

[`Q1`](Source/Part2/Q1.m) builds the included [five-bit character map](Source/Part2/Mapset.mat). The answer to Question 2 is the [encoding function](Source/Part2/freq_coding.m) and its [frequency table](Source/Part2/freq_table.m). [`Q3`](Source/Part2/Q3.m) plots both waveforms. The [decoder](Source/Part2/freq_decoding.m) takes an FFT of each 100-sample interval and selects the strongest candidate tone. See pages 14–20.

| Bits per symbol | Candidate tones | Intervals for `signal` | Decoded text |
| ---: | --- | ---: | --- |
| 1 | 12 and 37 Hz | 30 | `signal` |
| 5 | 9 through 40 Hz | 6 | `signal` |

## What changes under noise?

[`Q5`](Source/Part2/Q5.m) starts with low-variance Gaussian noise. [`Q6`](Source/Part2/Q6.m) increases the variance and prints each decoded message. [`Q7`](Source/Part2/Q7.m) tests 24 variance levels with 200 trials at each rate and level. A trial succeeds only if the entire word matches.

In the submitted run, the last variance before recovery fell below 95% was **2.00** at one bit per symbol and **1.75** at five. The faster setting sent the word in one fifth of the time. Results vary across runs. Pages 21–27 show the experiment, and pages 28–29 discuss frequency spacing and sampling rate.

**Skills practiced** · Spectral analysis, frequency-shift keying, FFT decoding and Monte Carlo simulation
