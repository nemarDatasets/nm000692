# Review packet: zenodo_11098996

- cid: zenodo:11098996 | family: snirf | census format: snirf | device: unknown | licence: CC-BY-4.0 | census hours 15.84 | census participants 7
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/zenodo_11098996/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/f39c2bb7ec/scripts/fnirs_bids (commit f39c2bb7ec)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/f39c2bb7ec/scripts/fnirs_bids/configs/zenodo_11098996.json

## Gate report
```json
{
 "id": "zenodo_11098996",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 1924,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 1627,
   "warning:JSON_KEY_RECOMMENDED": 244,
   "warning:EVENTS_TSV_MISSING": 53
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 80,
  "ok": 80,
  "data_exact": 80,
  "n_times_ok": 80,
  "time_equal": 80,
  "mne_ok": 80
 },
 "events": {
  "expected": 1301,
  "tsv": 1301,
  "src_stim_rows": 1301,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 327,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 327,
 "bytes": 1275823229,
 "subjects": 27,
 "hours": 15.836,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format snirf; formats seen {'snirf': 81, 'duplicates_by_fingerprint': 1, 'added_from_listing': 0, 'listing_copies': 1}; selected 80; ok 80; fail 0; subjects 27 (census measured unknown); hours 15.836; subject rules {'bids': 80}
- errors: 0
- first and last recordings (of 80):
  - {"bids": "sub-01/nirs/sub-01_task-Asana_nirs.snirf", "n_times_src": 34966, "n_times_out": 34966, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 49, "events_tsv": 49, "events_from": "snirf_stim", "fs": 25.0, "duration_s": 1398.64, "pos_dim": 2, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 48}}
  - {"bids": "sub-01/nirs/sub-01_task-Rest_run-1_nirs.snirf", "n_times_src": 9033, "n_times_out": 9033, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "snirf_stim", "fs": 25.0, "duration_s": 361.32, "pos_dim": 2, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 48}}
  - {"bids": "sub-02/nirs/sub-02_task-Asana_nirs.snirf", "n_times_src": 35076, "n_times_out": 35076, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 49, "events_tsv": 49, "events_from": "snirf_stim", "fs": 25.0, "duration_s": 1403.04, "pos_dim": 2, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 48}}
  - {"bids": "sub-30/nirs/sub-30_task-Rest_run-1_nirs.snirf", "n_times_src": 9032, "n_times_out": 9032, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "snirf_stim", "fs": 25.0, "duration_s": 361.28, "pos_dim": 2, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 48}}
  - {"bids": "sub-30/nirs/sub-30_task-Rest_run-2_nirs.snirf", "n_times_src": 17990, "n_times_out": 17990, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "snirf_stim", "fs": 50.0, "duration_s": 359.8, "pos_dim": 2, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 48}}
- aggregates over recordings: {'data_exact': 80, 'time_equal': 80, 'mne_ok': 80, 'optodes_differ_from_first_run': 0, 'pos_dim_2': 80, 'events_from_snirf_stim': 80}

## Tree (top level + first subject; tree total 327 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-01
- sub-02
- sub-03
- sub-04
- sub-05
- sub-06
- sub-07
- sub-09
- sub-10
- sub-11
- sub-12
- sub-13
- sub-14
- sub-16
- sub-17
- sub-18
- sub-19
- sub-20
- sub-21
- sub-22

## dataset_description.json
```
{
  "Name": "Yoga Asana Increases Pre-Frontal Cortex Activity and Reduces Resting State Functional Connectivity (fNIRS)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Goodrick, Michelle",
    "Guevara, Edgar"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.5281/zenodo.11098997",
    "https://zenodo.org/doi/10.5281/zenodo.11098996",
    "https://doi.org/10.1159/000545381"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "f39c2bb7ec",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.5281/zenodo.11098997",
      "URL": "https://zenodo.org/doi/10.5281/zenodo.11098996"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.1159/000545381)."
}

```
## participants.tsv
```
participant_id
sub-01
sub-02
sub-03
sub-04
sub-05
sub-06
sub-07
sub-09
sub-10
sub-11
sub-12
sub-13
sub-14
sub-16
sub-17
sub-18
sub-19
sub-20
sub-21
sub-22
sub-23
sub-25
sub-26
sub-27
sub-28
sub-29
sub-30

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# Yoga Asana Increases Pre-Frontal Cortex Activity and Reduces Resting State Functional Connectivity (fNIRS)

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

This dataset characterizes changes in the prefrontal cortex (PFC) before, during and after Yoga Asana (physical postures) with the mobile neuroimaging technique of functional near-infrared spectroscopy (fNIRS). Measurements were conducted with twenty-seven healthy adults executing four basic Asanas [...]

## Source

- Repository: zenodo (zenodo:11098996)
- Dataset DOI: https://doi.org/10.5281/zenodo.11098997
- URL: https://zenodo.org/doi/10.5281/zenodo.11098996
- Creators (repository metadata): Goodrick, Michelle; Guevara, Edgar
- Publication year: 2024
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: doi:10.1159/000545381 (Yoga Asana Increases Prefrontal Cortex Activity and Reduces Resting-State Functional Connectivity) [dataset config (reviewed)]

## Contents of this copy

- Recordings converted: 80 of 80 selected (snirf files in the release); subjects: 27; total duration: 15.836 h.
- fNIRS recording files found by the census, by format: {'snirf': 81, 'listing_copies': 1}. Only the snirf files were converted.
- 1 files hold the same data as another file (same signal fingerprint) and were converted once.
- Other files in the release, not converted (file type: count, from the census inventory): {'xlsx': 1}. They stay available from the source repository.
- Task labels: Asana = Yoga Asana posture session with stimulus markers; Rest = resting-state recordings 1 and 2 (run-1, run-2), as named in the release files.
- Tasks (BIDS task labels): Asana, Rest.
- Wavelengths (census, nm): 757; 843.
- Signal type (census): raw CW intensity (SNIRF dataType 1).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWAMPLITUDE': 3840}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 27 converted subjects. The release has no per-subject demographic table, so only participant_id is given.
- The release workbook (ANOVA_GrpStats_HBO_Final_Results_Demographics.xlsx, not converted) gives group demographics only: 27 volunteers, 20 women and 7 men.

## Conversion

- SNIRF files were copied object by object (signals, time, probe, stimuli and auxiliary groups unchanged). Only /nirs/metaDataTags was rewritten: SubjectID set to the BIDS label, MeasurementDate reduced to year-month-01 (or set to unknown when the tag held no date), and tags outside a technical allow-list (units, manufacturer, model, software version, measurement time of day) dropped.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 80 of 80 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.

## Optode positions

- The source files store a flat 2-D probe layout (z = 0 or 2-D arrays only). optodes.tsv gives x, y of that layout with z n/a; these are layout coordinates, not anatomical positions.
- Census position class: (c) 2D layout only.

## Events

- 1301 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.
- trial_type A-D are the stimulus names stored in the SNIRF files; the release results workbook names the four conditions PostureA-PostureD.
- Condition labels found by the census: A; B; C; D.

## Known gaps

- subject 01: the release folder holds two identical copies of the first resting-state recording (RestingState1_1 and RestingState1_2: same signal, duration and sampling rate); one is converted, and no second resting-state recording for this subject is in the release.


```
## sample sub-01/nirs/sub-01_task-Asana_nirs.json
```
{
  "TaskName": "Asana",
  "SamplingFrequency": 25.0,
  "NIRSChannelCount": 48,
  "NIRSSourceOptodeCount": 10,
  "NIRSDetectorOptodeCount": 8,
  "RecordingDuration": 1398.64,
  "RecordingType": "continuous"
}

```
## sample sub-01/nirs/sub-01_task-Asana_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 757	NIRSCWAMPLITUDE	S1	D1	757.0	n/a	good
S4_D1 757	NIRSCWAMPLITUDE	S4	D1	757.0	n/a	good
S3_D1 757	NIRSCWAMPLITUDE	S3	D1	757.0	n/a	good
S1_D2 757	NIRSCWAMPLITUDE	S1	D2	757.0	n/a	good
S2_D2 757	NIRSCWAMPLITUDE	S2	D2	757.0	n/a	good
S4_D2 757	NIRSCWAMPLITUDE	S4	D2	757.0	n/a	good
S5_D2 757	NIRSCWAMPLITUDE	S5	D2	757.0	n/a	good
S4_D3 757	NIRSCWAMPLITUDE	S4	D3	757.0	n/a	good
S5_D3 757	NIRSCWAMPLITUDE	S5	D3	757.0	n/a	good
S2_D4 757	NIRSCWAMPLITUDE	S2	D4	757.0	n/a	good
S5_D4 757	NIRSCWAMPLITUDE	S5	D4	757.0	n/a	good
S6_D4 757	NIRSCWAMPLITUDE	S6	D4	757.0	n/a	good
S7_D4 757	NIRSCWAMPLITUDE	S7	D4	757.0	n/a	good
S5_D5 757	NIRSCWAMPLITUDE	S5	D5	757.0	n/a	good
S6_D5 757	NIRSCWAMPLITUDE	S6	D5	757.0	n/a	good
S6_D6 757	NIRSCWAMPLITUDE	S6	D6	757.0	n/a	good
S7_D6 757	NIRSCWAMPLITUDE	S7	D6	757.0	n/a	good
S8_D6 757	NIRSCWAMPLITUDE	S8	D6	757.0	n/a	good
S9_D6 757	NIRSCWAMPLITUDE	S9	D6	757.0	n/a	good
S6_D7 757	NIRSCWAMPLITUDE	S6	D7	757.0	n/a	good
S8_D7 757	NIRSCWAMPLITUDE	S8	D7	757.0	n/a	good
S8_D8 757	NIRSCWAMPLITUDE	S8	D8	757.0	n/a	good
S9_D8 757	NIRSCWAMPLITUDE	S9	D8	757.0	n/a	good
S10_D8 757	NIRSCWAMPLITUDE	S10	D8	757.0	n/a	good
S1_D1 843	NIRSCWAMPLITUDE	S1	D1	843.0	n/a	good
S4_D1 843	NIRSCWAMPLITUDE	S4	D1	843.0	n/a	good
S3_D1 843	NIRSCWAMPLITUDE	S3	D1	843.0	n/a	good
S1_D2 843	NIRSCWAMPLITUDE	S1	D2	843.0	n/a	good
S2_D2 843	NIRSCWAMPLITUDE	S2	D2	843.0	n/a	good
S4_D2 843	NIRSCWAMPLITUDE	S4	D2	843.0	n/a	good
S5_D2 843	NIRSCWAMPLITUDE	S5	D
```
## sample sub-01/nirs/sub-01_task-Asana_events.tsv
```
onset	duration	trial_type	value
3.12	5.0	A	1.0
25.84	5.0	B	1.0
56.04	5.0	A	1.0
82.76	5.0	C	1.0
112.6	5.0	A	1.0
145.52	5.0	D	1.0
171.16	5.0	A	1.0
196.64	5.0	D	1.0
226.4	5.0	A	1.0
252.2	5.0	B	1.0
281.88	5.0	A	1.0
308.04	5.0	C	1.0
337.88	5.0	A	1.0
364.2	5.0	D	1.0
393.24	5.0	A	1.0
421.68	5.0	C	1.0
451.4	5.0	A	1.0
476.72	5.0	C	1.0
506.4	5.0	A	1.0
534.96	5.0	B	1.0
562.4	5.0	A	1.0
592.0	5.0	C	1.0
620.84	5.0	A	1.0
646.6	5.0	D	1.0
676.36	5.0	A	1.0
705.32	5.0	D	1.0
735.4	5.0	A	1.0
762.92	5.0	C	1.0
795.88	5.0	A	1.0
823.08	5.0	D	1.0
853.6	5.0	A	1.0
879.2	5.0	B	1.0
908.36	5.0	A	1.0
935.52	5.0	D	1.0
965.52	5.0	A	1.0
994.6	5.0	B	1.0
1023.56	5.0	A	1.0
1055.2	5.0	B	1.0
1084.4	5.0	A	1.0
1113.36	5.0	B	1.0
1143.32	5.0	A	1.0
1171.52	5.0	D	1.0
1200.32	5.0	A	1.0
1227.32	5.0	B	1.0
1256.6	5.0	A	1.0
1283.48	5.0	C	1.0
1313.84	5.0	A	1.0
1339.2	5.0	B	1.0
1369.52	5.0	A	1.0

```
## sample sub-01/nirs/sub-01_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	-6.0	0.0	n/a	n/a	n/a	n/a
S2	source	-3.0	0.0	n/a	n/a	n/a	n/a
S3	source	-8.49999	2.59809	n/a	n/a	n/a	n/a
S4	source	-6.0	5.19618	n/a	n/a	n/a	n/a
S5	source	-3.0	5.19618	n/a	n/a	n/a	n/a
S6	source	0.0	5.19618	n/a	n/a	n/a	n/a
S7	source	0.0	0.0	n/a	n/a	n/a	n/a
S8	source	3.0	5.19618	n/a	n/a	n/a	n/a
S9	source	3.0	0.0	n/a	n/a	n/a	n/a
S10	source	5.49999	2.59809	n/a	n/a	n/a	n/a
D1	detector	-7.5	2.59809	n/a	n/a	n/a	n/a
D2	detector	-4.5	2.59809	n/a	n/a	n/a	n/a
D3	detector	-4.5	7.79427	n/a	n/a	n/a	n/a
D4	detector	-1.5	2.59809	n/a	n/a	n/a	n/a
D5	detector	-1.5	7.79427	n/a	n/a	n/a	n/a
D6	detector	1.5	2.59809	n/a	n/a	n/a	n/a
D7	detector	1.5	7.79427	n/a	n/a	n/a	n/a
D8	detector	4.5	2.59809	n/a	n/a	n/a	n/a

```
## sample sub-01/nirs/sub-01_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "Only a flat 2-D probe layout (x, y; z absent or 0) is stored in the source file; z is n/a. These are layout coordinates, not anatomical positions, so no unit is given."
}

```
