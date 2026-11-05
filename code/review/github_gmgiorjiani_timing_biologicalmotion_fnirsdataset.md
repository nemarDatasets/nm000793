VERDICT: PASS

# QA review: github_gmgiorjiani_timing_biologicalmotion_fnirsdataset (lane 7, rv_03, 2026-11-05)

## Summary
17 NIRScout exports (s01..s17, one per participant) converted to SNIRF via the NIRx reader, converter c23d9f42a1
(GeneratedBy and code/summary.json agree; config identical in 0acef0edeb). Gates: validator 0 errors, round trip
17/17 exact (data, n_times, time), 3066/3066 events, privacy 0 findings, MNE 17/17. Subject count 17 = census 17.
No P0/P1. Follow-ups: event codes are NIRx header codes, not the condition labels documented in the release;
SNIRF probe positions are zero placeholders; Authors is a GitHub handle while the source README names the paper authors.

## Findings

### P2-1 trial_type holds raw NIRx header codes; the condition meaning is in Triggers/ and is not one-to-one
- Evidence: sub-01 events.tsv codes: 1 x1, 2..11 x6 (7 x5), 12 x60, 13 x60 (181 rows). Source fNIRS_Datase/Triggers/READ_ME.txt
  defines 10 stimulus labels (biological / non-biological motion at 0.2/0.4/6.4/12.8/25.6 fps), 12 = temporal reproduction onset,
  13 = inter-stimulus interval onset, each stimulus lasting 15 s. Triggers/s01.txt row 1 (label 20.2, frame 25) lines up with
  events.tsv row 1 (code 1, 6.144 s = frame 24 at 0.256 s), row 4 (16.4, frame 212) with code 4 at 54.272 s. Code 1 occurs once
  and code 7 five times in s01, so header codes are not a clean 1:1 condition key; users cannot decode conditions from this copy.
- Fix: (needs code) merge Triggers/<sub>.txt as trial_type (label per READ_ME), keep header code in `value`, and set
  duration 15 s for stimulus rows (source states it). Minimum (config): `events_note` stating that trial_type is the NIRx
  header code, that the condition key is Triggers/<subject>.txt + READ_ME.txt in the source release, codes 12/13 meanings,
  and the stated 15 s stimulus duration.

### P2-2 SNIRF probe positions are all-zero placeholders with LengthUnit mm
- Evidence: sub-01 SNIRF probe/sourcePos3D (16x3) and detectorPos3D all 0.0; metaDataTags LengthUnit=mm; no labels.
  optodes.tsv/coordsystem.json correctly say n/a, but mne.io.read_raw_snirf will place every optode at the origin.
  sourcePos3D has 16 rows while only 14 sources are used (NIRSSourceOptodeCount 14).
- Fix: (needs code, converter-wide) document in README/coordsystem that SNIRF positions are zero placeholders (or write NaN).
  probeInfo.mat in Detectors_and_Probes/ might hold template positions (census class (a) MNI/template 3D): reviewer did not open it.

### P2-3 Authors / Name from repository handle and slug; source README names the paper authors
- Evidence: dataset_description Authors ["Gmgiorjiani"], Name = repo slug; the source README.md states the study is
  Giorjiani G.M., Biazoli C.E., Caetano M.S., Exp Brain Res 239, 161-173 (2021); the config subjects_evidence repeats this.
  Validator warning TOO_FEW_AUTHORS.
- Fix (config): `"authors": ["Giorjiani, G. M.", "Biazoli, C. E.", "Caetano, M. S."]`,
  `"name": "Timing of biological vs non-biological motion (fNIRS, Giorjiani et al. 2021)"` (or similar, keep slug in README).

### P3-1 README "Original description" truncated to "... Giorjiani et al., 2020 - doi:"
- Evidence: README line under "Original description (repository metadata, shortened)" ends at "doi:" (census description field
  is cut the same way); the year 2020 vs Exp Brain Res 2021 (online 2020) is from the source text. Fix: take the description from
  the source README.md first sentence (full citation) instead of the truncated repository API text.

### P3-2 README "Wavelengths (census, nm): 2." mislabels a count as nm
- Evidence: README Contents section; SNIRF probe/wavelengths = [760, 850]. Fix: print "number of wavelengths: 2; values 760/850 nm
  (from s01 of the release, see notes)".

### P3-3 Wavelength values for s02-s17 inferred from s01 (documented)
- Evidence: config wavelengths_evidence; s02 .hdr states Device "NIRScout System", Sources=16, Detectors=16, Wavelengths=2.
  760/850 nm is the s01 header value and the NIRScout standard pair; inference is stated in README and Known gaps. Acceptable;
  optionally confirm from the paper methods (https://rdcu.be/b9CX3 per source README) and add to the evidence.

### P3-4 README "Notes from the readers" ends with ".." (double period). Cosmetic.

## Checks performed
- Read packet, gate_report, conversion_report, convert.log, privacy.json, config in snapshots c23d9f42a1 and 0acef0edeb (identical).
- h5py on sub-01 and sub-02 SNIRF: wavelengths [760,850], 86 measurement lists (wavelengthIndex 1/2, dataType 1 = CW amplitude),
  time step 0.256 s = 1/3.90625 Hz, metaDataTags MeasurementDate/Time "unknown", SubjectID plain codes, stim names numeric, no aux.
- Events: per-code counts for sub-01/02/17; onset alignment with Triggers/s01.txt frames (frames * 0.256 s, 1-frame offset from 0/1-based index).
- Privacy: grep of the BIDS tree for full dates; only README carries a source filename with year-month (day removed); no names;
  subject labels are the source folder numbers s01..s17 (plain codes). forbidden_tokens.txt is empty (tokens_checked 0), so the
  privacy gate had no source-specific tokens to look for; manual grep found nothing.
- Census row: 17 participants, 13.38 h, NIRx, 16x16 probe, 3.91 Hz, licence unknown -> License "unknown" is correct.

## Not covered
- probeInfo.mat contents (possible template positions), the s01 Homer .nirs and nirsLab .dat/.avg derivatives, the paper text
  (participant demographics, wavelengths), R project analysis files. Independent re-read of .wl1/.wl2 values (covered by the round-trip gate).
