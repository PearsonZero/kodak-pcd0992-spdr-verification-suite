# Research corrections and clarification — December 6, 2026

This document corrects interpretation and verification instructions for the historical Verification Suite. Original image contents and published JSON measurement records are retained. The archived May 2026 version remains available in Git history and through its original archival record.

## 1. Verification coverage and directory layout

The original commit `cef57f56af2e1e9eca4f35cbc098d578e9718eb7` used seven colon-delimited directories, whereas the verification script expected nested paths. The README command also omitted `--compare`. The repair normalizes these paths and explicitly requests comparison against the published JSON records. The comparison covers selected BPP, PCA percentages, condition number, correlations and SHA-256; it is not a check of every reported field. The verification command must fail if an expected stage or record is missing or a checked value differs. Historical measurement formulas are unchanged.

On December 6, the repaired branch was executed on a fresh clone: all 72 records matched, all 74 CODECHECK outputs were generated, and all 168 moved image and JSON files were confirmed byte-identical to the original commit by Git blob comparison. The strict script was also confirmed to fail when an image is missing, a checked value differs, or a non-empty output directory is reused. `verify.sh` writes each run to a new temporary directory and reports its location; earlier results are never deleted.

## 2. Interpretation of 72.7% BPP reduction

The mean paired reduction of approximately 72.7% compares prepared JPEGs (2560 × 1707) with their Facebook-downloaded counterparts (2048 × 1366), including rotated orientations where applicable. It measures the combined downstream resizing and recompression response of the prepared inputs, not an incremental treatment effect. An equivalently prepared untreated control was not included in this suite. Substantial BPP reductions could also occur for untreated uploads. BPP and absolute bytes are distinct quantities; no matched-fidelity or matched-bitrate comparison was established.

## 3. Comparative Baseline in the original README

The original README described Paper IV as a matched-resolution comparison and claimed a 54.5% reduction using means of 2.591 and 1.366 BPP. The compared outputs were at different resolutions (768-pixel originals and 2048-pixel prepared Facebook outputs). The two displayed means imply a ratio-of-means reduction of approximately 47.3%, not 54.5%.

The historical population analysis gives a mean of paired reductions of approximately 45.95% for the pooled 72 directional Q90 observations, approximately 54.13% after best-of-three selection per photograph, and approximately 48.93% for the ABC comparison condition. Only 26 of 72 directional Q90 observations had lower BPP than their ABC counterpart. The original claim that ABC produced no comparable reduction is not supported. ABC's exact preparation/provenance remains a limitation; it must not be silently equated with a fully matched untreated control. These values do not establish incremental encoding efficiency or comparable visual quality.

## 4. FB1/FB2 repeated-condition finding

The original README described equal global statistics as evidence of stability through a second lossy pass and reported approximately 1.5% file-size overhead. The prior quantitative reconciliation calculated mean paired overhead of approximately 1.05%. A December 6 decoded-image check of all 24 FB1/FB2 pairs found identical decoded pixel arrays, identical quantization tables, identical chroma sampling and identical application header segments, with distinct encoded bytes. Every FB2 file is larger than its FB1 counterpart (mean difference 4,887 bytes; range 2,750–8,735). The check script and its output are retained in the project records. The pixel identity explains the matching pixel-derived statistics, but does not establish that an additional lossy pixel transformation occurred. The specific cause of byte differences remains unassigned. The FB2 set is not independent confirmation of resilience through a second lossy transformation.

## 5. Terminology and numbering

Use SPDR without expansion in current public text. Its historical expansion is Sub-pixel Data Redistribution, not Spatial Pixel Data Redistribution. Retain the published series identifiers I–VI, with the Orthogonal Constraint as technical note III-N (3n) and the Verification Suite as V. The historical JSON field `loo_dev` is a residual from a fixed published regression, not a freshly fitted leave-one-out prediction error; retain its name for compatibility and correct the description.

## 6. Outstanding validation

Preserve the 24 clean/FB1/FB2 sets for future matched-scale fidelity and downstream degradation analysis. Compare conventionally prepared and SPDR outputs from a common source at matched dimensions, encoding histories, bitrate and fidelity. Record unfavorable and null results. No causal compression advantage or superior visual fidelity is established by this suite alone.
