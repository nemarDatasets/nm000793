[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000793-blue)](https://doi.org/10.82901/nemar.nm000793)

# fNIRS Recordings During Temporal Reproduction of Biological and Non-Biological Motion (17 Participants)

This raw BIDS-NIRS dataset contains all 17 continuous fNIRS recordings from Experiment III of Giorjiani, Biazoli and Caetano (2021). Each participant contributed one recording. The 17 SNIRF files total 13.3842 hours. Experiments I and II are outside the scope of this conversion.

## Source

Giuliana Martinatti Giorjiani, Claudinei Eduardo Biazoli and Marcelo Salvador Caetano released the data on GitHub. The conversion uses commit `bd32d44a19054b2a4c81d22412c83f679407143f` at https://github.com/Gmgiorjiani/Timing_BiologicalMotion_fNIRSdataset/tree/bd32d44a19054b2a4c81d22412c83f679407143f.

Please cite the data release and the study, “Differences in perceived durations between plausible biological and non-biological stimuli”, *Experimental Brain Research* 239, 161–173 (2021), https://doi.org/10.1007/s00221-020-05904-w.

## License and ethics

The authors granted written permission to distribute this BIDS conversion under Creative Commons Attribution 4.0 International (CC-BY-4.0). See `LICENSE` for the terms. The pinned GitHub tree has no license file.

Giorjiani et al. (2021) report the following in the Methods section.

> All experimental protocols in the three experiments were approved by the Institutional Review Board of Universidade Federal do ABC (UFABC).

## Task and markers

The same 17 participants took part in Experiments I and III. In Experiment III (`task-timingbiologicalmotion`), participants reproduced the durations of biological and non-biological motion clips. The clips lasted 15 seconds and played at 0.2, 0.4, 6.4, 12.8 or 25.6 frames per second.

The 17 `*_events.tsv` tables contain 3,066 hardware markers. Code 12 marks the onset of temporal reproduction and 13 marks the start of the interval between stimuli. Codes 1–11 preserve the stimulus markers as recorded. The separate trigger legend uses different labels for the ten stimulus conditions. The hardware tables contain 179 markers in one recording, 180 in nine and 181 in seven, whereas the legend describes 180 rows per recording. We retained the hardware codes without assigning a motion type or speed by row order. Marker durations are `n/a` because the hardware logged onsets only.

## Acquisition and conversion

NIRx NIRScout recordings contain 43 active source–detector pairs across 14 sources and 16 detectors. Each pair has two wavelength channels, giving 86 continuous-wave amplitude channels at 3.90625 Hz (3.91 Hz rounded). The study describes a NIRScout 16×16. The sidecars preserve the NIRStar model strings, NIRScout 16x24 for one recording and NIRScout System for 16.

One recording header specifies 760 and 850 nm. The other 16 specify only the wavelength count. The conversion uses the explicit values for all recordings with this layout. It preserves the uncalibrated detector amplitudes from the wavelength files without filtering, resampling or conversion to haemoglobin concentration. Channel units are `n/a`.

The study reports a 10–10 montage targeting the superior temporal sulcus and middle temporal gyrus. The recording headers lacked 3D positions and the conversion did not merge the separate probe files. Coordinates are NaN in SNIRF and `n/a` in the optode tables. Distance-dependent analyses require independently verified positions.

## File coverage and privacy

The source tree contains 163 files. The conversion uses the signal, header and marker information from 17 NIRx acquisitions. The BIDS tree stores each recording in a self-contained SNIRF file with a coded SubjectID and `unknown` for MeasurementDate and MeasurementTime. It requires no native companion files.

Native files remain upstream. These include 34 compressed wavelength files, 17 each of the HDR, INF, EVT, SET and TPL files, 34 text files (including 17 trigger tables and their legend), three MAT files, three DAT files, one AVG file and one NIRS file. The original README and RStudio project also remain upstream. The native headers and information files can contain names and acquisition dates.

## Using the files

- `participants.tsv` and `participants.json` list and define the coded identifiers.
- Each `sub-*/nirs/` directory holds the recording, acquisition sidecar, channel and optode tables, coordinate metadata and events. See `task-timingbiologicalmotion_events.json` for column definitions.
- `derivatives/neuralreport/report.html` presents automated quality checks. See `code/qc/README` for signal checks and the two flagged outliers. All 17 recordings are retained.
- `code/README` describes the conversion snapshot and example processing scripts. The snapshot lacks the original census inputs required to rerun the converter.
