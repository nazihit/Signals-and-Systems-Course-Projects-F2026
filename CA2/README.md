# CA2 · Template matching in photographs and video

[Signals and Systems](../) · University of Tehran · Fall 2026 (پاییز ۱۴۰۵)

[Source](Source/) · [Assignment](Description/CA2-Assignment.pdf) · [Report · 37 pages](Report/CA2-Report.pdf) · [Recorded results](Report/Results/)

The first four experiments work from a cropped plate up to a traffic video. The fifth searches a circuit board for several copies of a chip. Both tasks compare an image region with a known template.

## Find the chips

In MATLAB with Image Processing Toolbox, open [Part 5](Source/Part5/) as the Current Folder. Run [`p5`](Source/Part5/p5.m), then select [IC.png](Source/Part5/test/IC.png) first and [PCB.jpg](Source/Part5/test/PCB.jpg) second.

[ICrecognition.m](Source/Part5/ICrecognition.m) searches 21 scales at 0° and 180°. It scores each location by [normalized correlation](Source/Part5/mynormcorr2.m) and keeps the best candidate from each group of overlapping matches. The submitted example finds three chips, including one upside down. See pages 32–37 of the report.

![Chip template, circuit board and three matches outlined in blue](Report/Results/Part5/Output.png)

## Read plates and track vehicles

Open each part separately. The saved training matrices are included, so you can run the entry script directly and choose an input from the linked folder.

| Part | Run | Input | Saved output | Report pages |
| --- | --- | --- | --- | --- |
| [1 · Latin characters](Source/Part1/) | [`p1`](Source/Part1/p1.m) | [Cropped plates](Source/Part1/tests/) | [Text readings](Report/Results/Part1/) | 3–13 |
| [2 · Persian characters](Source/Part2/) | [`p2`](Source/Part2/p2.m) | [Cropped plate](Source/Part2/test/plate.jpg) | [Text reading](Report/Results/Part2/number_Plate2.txt) | 14–19 |
| [3 · Plate localization](Source/Part3/) | [`p3`](Source/Part3/p3.m) | [Vehicle photos](Source/Part3/tests/) | [Text readings](Report/Results/Part3/) | 20–27 |
| [4 · Vehicle tracking](Source/Part4/) | [`p4`](Source/Part4/p4.m) | [Traffic clip](Source/Part4/test/test.mp4) | [Annotated video](Report/Results/Part4/tracked_video.mp4) · [Track summary](Report/Results/Part4/cars_result.txt) | 28–32 |

**Training data.** To rebuild the matrices, run [`maketrainset`](Source/Part1/maketrainset.m) in Part 1 or `maketrainset2` in [Part 2](Source/Part2/maketrainset2.m), [Part 3](Source/Part3/maketrainset2.m) or [Part 4](Source/Part4/maketrainset2.m). The Latin set uses 10 digits and 26 capitals. The [lowercase templates](Source/Part1/Lowercase/) are included separately because the recognizer skips them. Each Persian set has 25 templates.

**From photos to video.** [The plate locator](Source/Part3/findplate.m) checks candidate blue strips against the character shapes to their right. The video script combines readings across frames by voting at each character position. Speed is measured in pixels per second.

**Comparing runs.** The original traffic input has 64 frames and the submitted annotated clip has 63. Both play at about 30 fps. Use timestamps when comparing the two. The script writes `cars_result.txt` and `tracked_video.mp4` or an AVI fallback in the working folder. The submitted outputs stay in [Report/Results](Report/Results/).

**Skills practiced** · Segmentation, template matching, multi-scale search and video tracking
