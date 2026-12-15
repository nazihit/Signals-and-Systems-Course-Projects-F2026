# Template matching in photographs and video

[Signals and Systems](../) · CA2 · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

The project uses segmentation and correlation to recognize characters, then extends the approach to moving vehicles and electronic components.

[Assignment](Assignment.pdf) · [Report](Report.pdf)

**Skills practiced**  
Segmentation · Template matching · Multi-scale search · Video tracking

## Try the circuit-board example

Set MATLAB's current folder to [Part 5](Part5/), run `p5` and choose `test/IC.png` followed by `test/PCB.jpg`. [ICrecognition.m](Part5/ICrecognition.m) compares rotated and scaled templates, filters overlapping candidates and reports the location and score of each match.

![Recorded PCB template-matching result](Part5/Output.png)

## Character recognition

| Folder | Run in order | Input |
| --- | --- | --- |
| [Part 1](Part1/) | `maketrainset`, `p1` | Cropped Latin-character plate |
| [Part 2](Part2/) | `maketrainset2`, `p2` | Cropped Persian plate |
| [Part 3](Part3/) | `maketrainset2`, `p3` | Full vehicle photograph |
| [Part 4](Part4/) | `maketrainset2`, `p4` | Traffic video |

The training scripts build local MAT files from the included glyphs. The video script tracks vehicles, picks crops from each track and combines character readings across frames.

The examples include [Latin characters](Part1/tests/), a [Persian plate](Part2/test/), [vehicle photographs](Part3/tests/) and the [traffic clip](Part4/test/test.mp4). Compare the [annotated video](Part4/tracked_video.mp4) with the [recorded readings](Part4/cars_result.txt).
