[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000692-blue)](https://doi.org/10.82901/nemar.nm000692)

# Yoga Asana Increases Pre-Frontal Cortex Activity and Reduces Resting State Functional Connectivity

This BIDS-NIRS conversion contains continuous-wave fNIRS recordings from 27 healthy adults during Yoga Asana and resting-state tasks. It preserves the released signal values, sampling rates, channel lists, and event markers.

## Source

Associated paper: Goodrick M, Kolosovas-Machuca ES, Guevara E (2025). “Yoga Asana Increases Prefrontal Cortex Activity and Reduces Resting-State Functional Connectivity.” Complementary Medicine Research 32(3), 214-223. https://doi.org/10.1159/000545381

Source release: Goodrick, Michelle, and Guevara, Edgar. Zenodo record 11098997, https://doi.org/10.5281/zenodo.11098997 (version 1, published 2024-05-01). The source and this conversion are licensed CC-BY-4.0. The original source files are not included in this repository; download them from the Zenodo record.

## Dataset summary

- Participants: 27 subjects listed in `participants.tsv`; no sessions are present.
- Recordings: 80 SNIRF recordings: 27 Asana recordings and 53 Rest recordings.
- Channel counts: every recording has 48 channels (`channel_counts=48` for 80/80 recordings).
- Sampling rates: 25.0 Hz for 50 recordings and 50.0 Hz for 30 recordings.
- Device: continuous-wave fNIRS with 10 sources, 8 detectors, and 48 channels (24 source-detector pairs) at 757 and 843 nm.
- Signals: raw continuous-wave intensity; no filtering, resampling, cropping, or rescaling was applied.
- Events: 1,301 events across the recordings with stimulus labels A, B, C, and D. The Zenodo record gives their meaning: A = Tadasana, B = Uttanasana, C = Adho Mukah Svasana, D = Urdhva Muka Svasana (spelling as in the record).

## Participants

`participants.tsv` contains only `participant_id`; the source provides group-level demographics rather than per-subject demographic data. The source release reports 27 volunteers, 20 women, and 7 men.

## Ethics

"Experimental procedures were performed in accordance with the Declaration of Helsinki, reviewed and approved by the Coordinación para la Innovación y la Aplicación de la Ciencia y la Tecnología (CIACYT), Universidad Autónoma de San Luis Potosí Ethics Committee Institutional Review Board (CIACYT-CEI-003)." (Goodrick et al. 2025, https://doi.org/10.1159/000545381)

## Conversion notes

SNIRF signals, time vectors, probes, stimuli, and auxiliary groups were copied object by object. Only technical metadata needed for BIDS curation was normalized: `SubjectID` uses the BIDS label, recording dates are coarsened to `2023-01-01`, the clock time of each recording (`MeasurementTime`) is kept as released, and non-technical metadata is omitted. All 80 outputs were re-read and compared with the source records; signal values, time vectors, channel lists, and events matched.

One duplicate source resting-state file for subject 01 had the same signal fingerprint as another source file. It was represented once in this repository.

## Optode positions

The recordings contain a flat 2-D probe layout. `optodes.tsv` provides layout coordinates, not anatomical positions; the z coordinate is not available.

## Directory layout

The repository contains:

- `LICENSE`, `README`, `CHANGES`, `dataset_description.json`, `participants.tsv`, `participants.json`, and `task-Asana_events.json`.
- `code/`, including `conversion/`, `paper_match/`, `pipeline/`, `processing/`, `qc/`, `review/`, and `summary.json`.
- `derivatives/neuralreport/` with `dataset_description.json`, `README.md`, `summary.json`, and `report.html`.
- `sub-*/nirs/` directories containing each subject’s `*_nirs.snirf`, `*_nirs.json`, `*_channels.tsv`, events where present, `*_optodes.tsv`, and `*_coordsystem.json` files.

The upstream archive and group-statistics workbook are not copied into this repository; they remain available from the cited source release. The source-file-to-BIDS subject mapping is likewise not distributed.

## Quality and known limitation

All 80 recordings load as SNIRF files, and their BIDS sidecars report the measured sampling rates above. The source optode layout is a flat 2-D layout, so source-detector distances inferred from it should not be used as anatomical distances for downstream Beer-Lambert calculations; use distances reported by the source or paper instead.

### Channel quality

In `*_channels.tsv`, 24 of the 3,840 channel entries in 12 recordings (8 participants) are marked `bad`. `status_description` gives the reason. No recording was changed.

Each recording was divided into windows of one second. The typical light of a recording is the median over its channels of each channel's median. A channel is marked `bad` if, for at least half of the windows, one of these holds:

- it is constant, or it is bright and flat at a ceiling (standard deviation below 0.01% of the mean);
- its mean is below 1% of the typical light, and no heartbeat is visible in its spectrum.

| Reason | Channels | Recordings | Participants |
| --- | --- | --- | --- |
| Saturated at about 0.95 | 18 | 7 | 6 |
| Dark, no heartbeat | 6 | 5 | 3 |

**Heartbeat test.** The spectrum is the median over segments of 25 seconds. At the pulse frequency common to the recording's channels (searched from 0.8 to 2 Hz), a peak at least twice as high as its surroundings counts as a heartbeat. The test needs a sampling rate of at least 8 Hz and two minutes of data, and it is used only where at least 80% of the channels with normal light pass it. It did not work in 10 recordings: sub-09_task-Asana, sub-11_task-Asana, sub-12_task-Asana, sub-13_task-Asana, sub-16_task-Asana, sub-17_task-Asana, sub-18_task-Asana, sub-23_task-Asana, sub-26_task-Asana, sub-28_task-Asana. Movement can hide a heartbeat, and channels close to the limit can fall on either side.

**Dark channels.** The table lists the 16 channels below 1% of the typical light in at least half of the windows. The 6 marked `bad` are in bold. The other 10 are still marked `good`: 9 show a heartbeat, and in sub-28_task-Asana the test did not work. They are weak; check them before computing HbO and HbR.

| Recording | Dark channels |
| --- | --- |
| sub-04_task-Asana | S8_D7 757 |
| sub-04_task-Rest_run-2 | S8_D7 757 |
| sub-06_task-Asana | **S8_D7 757** |
| sub-06_task-Rest_run-1 | S8_D7 757 |
| sub-06_task-Rest_run-2 | S8_D7 757 |
| sub-21_task-Asana | **S8_D7 757** |
| sub-21_task-Rest_run-1 | S4_D3 757, S4_D3 843, S5_D3 757, **S8_D7 757** |
| sub-21_task-Rest_run-2 | S6_D7 757, **S8_D7 757**, S8_D7 843 |
| sub-28_task-Asana | S4_D3 757 |
| sub-28_task-Rest_run-1 | **S8_D7 757**, **S8_D7 843** |

**Saturation.** Bright channels stop at a ceiling of about 0.95. In 111 channels (17 recordings, 15 participants), at least 10% of the windows are flat and above 0.9. The 18 channels where it is at least half are marked `bad` and are in bold. Check the others before computing HbO and HbR.

| Recording | Channels at the ceiling |
| --- | --- |
| sub-03_task-Asana | S8_D7 757, S8_D7 843, S9_D8 757 |
| sub-05_task-Asana | S10_D8 757, S10_D8 843 |
| sub-07_task-Asana | S5_D3 757, S5_D3 843, S5_D5 757, S5_D5 843, S6_D5 757, S6_D5 843, S6_D7 757, **S6_D7 843**, **S8_D7 757**, **S8_D7 843** |
| sub-09_task-Asana | S4_D3 757, S4_D3 843, S5_D3 757, S5_D3 843, S6_D7 757, **S6_D7 843** |
| sub-11_task-Asana | S5_D3 757, S5_D3 843, S8_D7 757, **S8_D7 843** |
| sub-12_task-Asana | S8_D8 757, S8_D8 843 |
| sub-14_task-Asana | S1_D2 757 |
| sub-16_task-Asana | **S10_D8 757**, **S10_D8 843**, S4_D3 757, S4_D3 843, S5_D4 757, S5_D4 843, **S9_D8 757**, **S9_D8 843** |
| sub-17_task-Asana | S5_D3 757, S5_D3 843, S5_D5 757, S5_D5 843, S6_D5 757, S6_D5 843, S6_D7 757, S6_D7 843 |
| sub-18_task-Asana | S4_D2 757, S4_D2 843, S5_D2 757, S5_D2 843, S8_D6 843, S8_D8 757, S8_D8 843 |
| sub-20_task-Asana | S3_D1 843, S5_D5 843, S7_D4 757, S7_D4 843, S8_D7 757, S8_D7 843 |
| sub-22_task-Asana | S10_D8 757, S10_D8 843, S4_D3 757, S4_D3 843, S5_D2 757, S5_D2 843, S5_D3 757, S5_D3 843, **S5_D4 757**, **S5_D4 843**, **S5_D5 757**, **S5_D5 843**, S6_D4 757, S6_D4 843, **S6_D5 757**, **S6_D5 843**, S6_D7 757, S6_D7 843, S8_D6 757, S8_D6 843, S8_D7 757, S8_D7 843, S8_D8 757, S8_D8 843 |
| sub-22_task-Rest_run-1 | **S5_D2 757** |
| sub-25_task-Asana | S5_D4 757, S5_D4 843 |
| sub-28_task-Asana | S3_D1 757, S3_D1 843, S5_D4 757, S5_D4 843, **S5_D5 757**, **S5_D5 843**, S6_D4 757, S6_D4 843, S6_D5 757, S6_D5 843, S8_D6 757, S8_D6 843, S8_D8 757, S8_D8 843 |
| sub-30_task-Asana | S5_D3 757, S5_D3 843, S5_D4 757, S5_D4 843, S5_D5 757, S5_D5 843, S6_D5 757, S6_D5 843, S6_D7 757, S6_D7 843, S8_D7 757, S8_D7 843 |
| sub-30_task-Rest_run-2 | S4_D2 757 |

**No heartbeat in other channels.** In 99 more channels, no heartbeat is visible, but they get at least 1% of the typical light, so they are not marked. Number of channels by recording: sub-01_task-Asana (3), sub-02_task-Asana (3), sub-03_task-Asana (4), sub-05_task-Asana (7), sub-07_task-Asana (10), sub-09_task-Rest_run-1 (2), sub-09_task-Rest_run-2 (1), sub-10_task-Asana (4), sub-14_task-Asana (6), sub-17_task-Rest_run-1 (3), sub-20_task-Asana (7), sub-21_task-Asana (10), sub-21_task-Rest_run-2 (1), sub-22_task-Asana (14), sub-22_task-Rest_run-2 (2), sub-25_task-Asana (8), sub-26_task-Rest_run-1 (1), sub-27_task-Asana (3), sub-29_task-Asana (6), sub-30_task-Asana (4).
