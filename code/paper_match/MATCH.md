# Paper/report match of this deposit

- Paper: Giuliana Martinatti Giorjiani (first author) (2020). Differences in perceived durations between plausible biological and non-biological stimuli. Experimental Brain Research. https://doi.org/10.1007/s00221-020-05904-w
- Association: confirmed (N: Experiment III used the 17 participants of Experiment I / deposit 17 sub-* folders, 17 recordings; task: prospective temporal reproduction of biological / non-biological movie clips (Experiment III) / deposit TaskName timingbiologicalmotion; triggers README: [...]; device: NIRScout 16x16 (NIRx), 43 channels, 14 sources, 16 detectors / deposit NIRScout (NIRx), 3.90625 Hz, 760/850; 14 sources, 16 detectors, 43 pairs; authors: Giorjiani GM (first author) / deposit GitHub Gmgiorjiani/Timing_BiologicalMotion_fNIRSdataset; ReferencesAndLinks doi 10.1007/s00221-020-05904-w; dates: bioRxiv June 2019; Exp Brain Res 2020 / deposit GitHub release (2021)).
- Match made by the facts lane against commit 74ec5b686087037a20d962c1cae9ac591df42540; written into the deposit by the paperenrich writer lane (subagent 9150a19c).
- Licence of the copy used: cc-by-nc-nd (no redistribution: quotes cut to 200 characters).
- Quotes are verbatim from the paper/report; quotes that the privacy screen flags are withheld (source/page kept).
- Verdicts: agree = same value; fill = stated by the paper/report, missing in the deposit; disagree = different value (the data are kept; see README Known issues).

| fact | deposit value | paper value | verdict | quote | source/page |
| --- | --- | --- | --- | --- | --- |
| device.make | NIRx Medizintechnik GmbH | NIRx | agree | "Hemodynamic signal was acquired with a NIRScout 16x16 S/N: 073, NIRx hardware, and recorded by NIRx NIRStar 14-2 software." | doi:10.1007/s00221-020-05904-w, page 17, paragraph 48 |
| device.model | NIRScout System, NIRScout 16x24 | NIRScout 16x16 | disagree | "Hemodynamic signal was acquired with a NIRScout 16x16 S/N: 073, NIRx hardware" | doi:10.1007/s00221-020-05904-w, page 17, paragraph 48 |
| device.sampling_rate_hz | 3.90625 | 3.9 | agree (note: from the release's trigger READ_ME, not the paper) | "The second column refers to the event onset frame (sampling rate = 3.9 Hz, i.e. approximately 4 frames/second)" | doi:10.1007/s00221-020-05904-w, attached document fNIRS_Datase/Triggers/READ_ME.txt > READ_ME.txt, paragraph 11 |
| placement.n_sources | 14 | 14 | agree | "The total setup was formed by 43 channels (14 sources and 16 detectors)" | doi:10.1007/s00221-020-05904-w, page 17, paragraph 48 |
| placement.n_detectors | 16 | 16 | agree | "The total setup was formed by 43 channels (14 sources and 16 detectors)" | doi:10.1007/s00221-020-05904-w, page 17, paragraph 48 |
| placement.n_channels | 43 | 43 | agree | "The total setup was formed by 43 channels (14 sources and 16 detectors)" | doi:10.1007/s00221-020-05904-w, page 17, paragraph 48 |
| placement.system | Other (n/a) | 10-10 | fill | "converted from Talairach coordinates to 10-10 NIRS channel system" | doi:10.1007/s00221-020-05904-w, page 17, paragraph 48 |
| placement.holder | not stated | fNIRS cap | fill | "Experiment III, fNIRS cap configuration and channel time series." | doi:10.1007/s00221-020-05904-w, page 22, paragraph 56 |
| placement.regions | not stated | superior temporal sulcus (bilateral), middle temporal gyrus (bilateral) | fill (note: channels outside the ROIs used for global signal regression) | "The regions of interest (ROIs) were set over the Superior Temporal Sulcus and Middle Temporal Gyrus (Figure 5A)." | doi:10.1007/s00221-020-05904-w, page 17, paragraph 48 |
| participants.n | 17 | 17 | agree | "Seventeen healthy undergraduate students participated in this experiment (8 women, mean age: 23.0 ±3.7 years). \|\| The same participants from Experiment I also participated in the third experiment." | doi:10.1007/s00221-020-05904-w, page 8 ; page 16, paragraph 21 |
| participants.age_mean | not stated | 23 | fill | "Seventeen healthy undergraduate students participated in this experiment (8 women, mean age: 23.0 ±3.7 years)." | doi:10.1007/s00221-020-05904-w, page 8, paragraph 21 |
| participants.age_sd | not stated | 3.7 | fill | "Seventeen healthy undergraduate students participated in this experiment (8 women, mean age: 23.0 ±3.7 years)." | doi:10.1007/s00221-020-05904-w, page 8, paragraph 21 |
| participants.age_unit | not stated | years | fill | "(8 women, mean age: 23.0 ±3.7 years)" | doi:10.1007/s00221-020-05904-w, page 8, paragraph 21 |
| participants.population | not stated | adults | fill | "Seventeen healthy undergraduate students participated in this experiment" | doi:10.1007/s00221-020-05904-w, page 8, paragraph 21 |
| ethics (committee; protocol) | n/a | Institutional Review Board of Federal University of ABC | stated | "protocols in the three experiments herein reported were approved by the Institutional Review Board of Federal University of ABC" | doi:10.1007/s00221-020-05904-w, page 7, paragraph 15 |
