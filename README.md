[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.20148091.svg)](https://doi.org/10.5281/zenodo.20148091)

# Photographic Signal Verification Suite — Kodak PCD0992

**An empirical investigation of downstream photographic compression and the persistence of covariance geometry, supported by an independently executable verification framework across the Kodak PCD0992 photographic population.**

---

<a name="research-status--december-2026"></a>

## Research status

This investigation examines downstream photographic compression in relation to the statistical organization of the decoded signal. Of particular interest is the extent to which global covariance geometry persists as the encoded representation undergoes resizing and recompression.

Across the evaluated photographic population, substantial changes in encoding density accompany comparatively small variations in inter-channel correlation and principal-axis orientation.

The two downstream download conditions also exhibit identical decoded pixel arrays across all 24 photographs despite differences in their encoded file sizes. This distinction provides a basis for examining the encoded representation independently of the statistical characteristics of the decoded signal.

The repository establishes an independently executable verification framework for examining selected published measurements directly from the archived photographic assets and corresponding measurement records.

The investigation characterizes statistical persistence within the evaluated processing conditions. Comparative encoding efficiency and photographic fidelity remain distinct subjects of investigation.

Methodological qualifications and verification scope are documented in [CORRECTIONS.md](CORRECTIONS.md).

<a name="abstract"></a>

## Overview

Downstream image processing alters the encoded representation of a photographic signal. The extent to which its underlying statistical organization persists during these transformations provides a framework for examining the relationship between photographic signal structure and compression.

This investigation evaluates that relationship across the 24 photographs of the Kodak Lossless True Color Image Suite (PCD0992). Each photograph is represented by a prepared source image and two subsequent Facebook download conditions (FB1 and FB2), establishing a population of 72 measurement records. The 24 original Kodak PNGs are included as reference assets.

Mean encoding density decreases from 4.803 bits per pixel in the prepared source population to 1.312 following the first downstream processing condition. The mean paired reduction is approximately 72.7%, with individual reductions ranging from 68.5% to 76.8%.

Alongside this change in encoding density, the population exhibits substantial consistency in its global statistical characteristics. Mean absolute inter-channel correlation changes from 0.8473 to 0.8482, while the mean proportion of variance associated with the first principal component changes from approximately 90.41% to 90.47%.

A subsequent reconstruction of covariance geometry from the archived statistical measurements further characterizes this persistence. Across the 24 photographs, the 72 sign-invariant principal-axis comparisons between the prepared source and first downstream condition exhibit reconstructed angular displacements with a maximum estimated value of approximately 0.32°. These estimates derive from rounded archived channel statistics rather than direct pixel-level PCA; 0.32° is not a certified full-precision bound.

The prepared source images measure 2560 × 1707 pixels, while the downstream images measure 2048 × 1366 pixels, or their orientation equivalents. The measured compression response therefore encompasses both resizing and recompression.

Examination of the two downstream conditions identifies identical decoded pixel arrays despite differences in encoded file size. The matching pixel-derived measurements characterize the equivalence of these decoded outputs rather than establishing resilience through an additional lossy transformation.

The accompanying verification framework supports independent examination of selected published measurements and recorded file identities directly from the archived assets. The later covariance reconstruction and FB1/FB2 decoded-array comparison are separate analyses, not checks performed by the public verifier.

Together, these observations establish an empirical characterization of downstream compression and global statistical persistence. No equivalently prepared untreated baseline is included; the observed BPP reduction is not an incremental treatment effect. Comparative encoding efficiency and the preservation of local photographic information require separate evaluation under matched experimental conditions. The study has not undergone formal peer review.

Baetzel, J. (2026). Kodak PCD0992 Inter-Channel Redundancy Series.

---

## Quick Verification

```bash
git clone https://github.com/PearsonZero/kodak-pcd0992-spdr-verification-suite
cd kodak-pcd0992-spdr-verification-suite
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python scripts/verify_suite.py --compare data/json/clean data/json/fb1 data/json/fb2
```

The command measures the 72 prepared and downstream JPEG files (24 per condition), produces 74 verification outputs and compares selected statistics and SHA-256 hashes against the published JSONs. It requires a new or empty output directory; use `--output` with a fresh path for subsequent runs. A missing record or checked mismatch causes failure. The direct command writes to `verification_output/`, the paths listed in `codecheck.yml`. Alternatively, `./verify.sh` runs the same comparison in a new temporary directory each time, reports its location and never overwrites earlier results. The original PNGs are reference assets, not part of this 72-record comparison.

A new Facebook upload/download can be measured with `python scripts/batch_measure.py path/to/downloaded/image.jpg`. Contemporary platform processing may differ from the historical run; this is not a guarantee of reproducing historical bytes or pixel values.

---

![Conceptual Geometry](figures/covariance_geometry_concept.png)

*Conceptual illustration of the research motivation, not a measured covariance comparison or an established mechanism of encoding efficiency.*


---

## Scope & Limitations

The suite measures statistical and compression-related behavior before and after downstream processing. Standard image formats and codecs were used. The proprietary upstream preparation is not regenerated by the verification script.

The data do not isolate covariance geometry from resizing, recompression or preparation history. Substantial BPP reductions could also occur for untreated uploads. BPP and absolute bytes are distinct; the study includes no matched-fidelity or matched-bitrate comparison. Global covariance, correlation and BPP do not establish perceptual quality or local detail preservation. The proposed connection between signal geometry and encoding response remains a research question rather than an established causal conclusion. See [CORRECTIONS.md](CORRECTIONS.md). Findings should not be generalized beyond the evaluated corpus without further validation.

---

## Dataset Provenance

The evaluation corpus is derived exclusively from the Kodak Lossless True Color Image Suite (PCD0992), a widely referenced benchmark dataset in image compression research. The canonical source is:

> https://r0k.us/graphics/kodak/

The 24 images span a wide range of photographic content and inter-channel covariance geometries — from highly correlated (near one-dimensional) to strongly three-dimensional color distributions. Condition numbers range from 7.55 to 1,739.16 across the suite, covering more than two orders of magnitude.

No additional training datasets, external learned models, or supplementary image corpora are incorporated into the verification framework. SHA-256 hashes in the published measurement records identify the 72 prepared and downstream assets. A matching hash checks file identity, not experimental validity.

---

## Research Series

This verification suite is Paper V of the six-part Kodak research series, with the Orthogonal Constraint recorded separately as Technical Note III-N (3n).

| # | Focus | Repository | DOI |
|---|-------|-----------|-----|
| 1 | Statistical Characterization | [kodak-pcd0992-statistical-characterization](https://github.com/PearsonZero/kodak-pcd0992-statistical-characterization) | [10.5281/zenodo.20148205](https://doi.org/10.5281/zenodo.20148205) |
| 2 | BT.601 Decorrelation Gap | [kodak-pcd0992-bt601-decorrelation-gap](https://github.com/PearsonZero/kodak-pcd0992-bt601-decorrelation-gap) | [10.5281/zenodo.20148225](https://doi.org/10.5281/zenodo.20148225) |
| 3 | Geometry of Misalignment | [kodak-pcd0992-geometry-of-misalignment](https://github.com/PearsonZero/kodak-pcd0992-geometry-of-misalignment) | [10.5281/zenodo.20148259](https://doi.org/10.5281/zenodo.20148259) |
| 3n | Orthogonal Constraint (Technical Note) | [kodak-pcd0992-orthogonal-constraint](https://github.com/PearsonZero/kodak-pcd0992-orthogonal-constraint) | [10.5281/zenodo.20148282](https://doi.org/10.5281/zenodo.20148282) |
| 4 | Directional Perturbation | [kodak-pcd0992-directional-perturbation-compression-response](https://github.com/PearsonZero/kodak-pcd0992-directional-perturbation-compression-response) | [10.5281/zenodo.20148312](https://doi.org/10.5281/zenodo.20148312) |
| 5 | **Verification Suite** | **this repository** | [10.5281/zenodo.20148091](https://doi.org/10.5281/zenodo.20148091) |
| 6 | Multi-Codec Compression Response | [kodak-pcd0992-multi-codec-compression-response](https://github.com/PearsonZero/kodak-pcd0992-multi-codec-compression-response) | [10.5281/zenodo.20210244](https://doi.org/10.5281/zenodo.20210244) |

---

## Validated Environment

The following environment was used for all primary verification runs. While the scripts use standard Python libraries and should function across platforms, these are the conditions under which the reported measurements were generated and validated.

- **Runtime:** Python 3.9+
- **Dependencies:** NumPy (covariance and eigenvalue computation), Pillow (JPEG decode and pixel array access)
- **Operating System:** macOS (Darwin x86_64/arm64)
- **Shell:** Zsh
- **Filesystem:** UTF-8, deterministic file ordering

BPP is calculated as `(file_size_bytes × 8) / pixel_count` — integer-derived and platform-independent. Covariance matrices and eigenvalues are computed via NumPy from raw 8-bit RGB pixel arrays. No floating-point determinism constraints apply to the primary BPP measurements.

---

## Summary Statistics

| Metric | Value |
|--------|-------|
| Corpus Size | 24 images (Kodak PCD0992) |
| Mean BPP (Prepared Source) | 4.803 |
| Mean BPP (FB1 Output) | 1.312 |
| Mean Paired BPP Reduction (Source → FB1) | 72.7% |
| Paired Reduction Range (Source → FB1) | 68.5% – 76.8% |
| Downstream download conditions | 2 (FB1 + FB2) |
| Published measurement records | 72 JSON records (24 images × 3 conditions) |
| Hash Validation | SHA-256 (72/72 JSON-to-image alignment) |
| Mean Avg \|r\| (Source) | 0.8473 |
| Mean Avg \|r\| (FB1 Output) | 0.8482 |

### Comparative Baseline

The 72.7% figure is a prepared-source-to-Facebook-output comparison, not a treatment-versus-control estimate. Paper IV used different input/output resolutions and preparation histories; it did not establish a matched-resolution baseline.

Paper IV reports approximately 45.95% mean paired BPP reduction across the 72 directional Q90 observations, 54.13% for best-of-three selection and 48.93% for the ABC comparison. These values characterize different comparisons; ABC preparation provenance remains unresolved, and neither study establishes incremental encoding efficiency. Historical figures and definitions are documented in [CORRECTIONS.md](CORRECTIONS.md).

---

## Per-Image Verification Results

The complete per-image verification outputs are included below to preserve transparency and permit independent inspection of aggregate behavior across the Kodak PCD0992 corpus. Summary statistics reported elsewhere in this document are derived directly from these deterministic measurements.

Machine-readable verification outputs are provided in `data/json/clean/`, `data/json/fb1/`, and `data/json/fb2/`. The table and figure below are human-readable summaries.

![Per-Image BPP Reduction Chart](figures/bpp_reduction_chart.png)

| Image | Source BPP | FB1 BPP | FB2 BPP | Source → FB1 reduction | Avg \|r\| |
|-------|-----------|---------|---------|-----------|-----------|
| kodim01 | 5.191 | 1.400 | 1.416 | 73.0% | 0.891 |
| kodim02 | 5.628 | 1.775 | 1.790 | 68.5% | 0.613 |
| kodim03 | 3.962 | 1.024 | 1.033 | 74.2% | 0.546 |
| kodim04 | 4.637 | 1.287 | 1.295 | 72.2% | 0.722 |
| kodim05 | 5.707 | 1.396 | 1.417 | 75.5% | 0.890 |
| kodim06 | 4.958 | 1.491 | 1.513 | 69.9% | 0.975 |
| kodim07 | 4.240 | 1.126 | 1.138 | 73.4% | 0.831 |
| kodim08 | 5.658 | 1.459 | 1.481 | 74.2% | 0.947 |
| kodim09 | 4.333 | 1.151 | 1.159 | 73.4% | 0.855 |
| kodim10 | 4.465 | 1.221 | 1.230 | 72.7% | 0.940 |
| kodim11 | 4.555 | 1.337 | 1.347 | 70.6% | 0.858 |
| kodim12 | 4.021 | 1.106 | 1.116 | 72.5% | 0.916 |
| kodim13 | 6.040 | 1.569 | 1.594 | 74.0% | 0.967 |
| kodim14 | 5.078 | 1.386 | 1.398 | 72.7% | 0.660 |
| kodim15 | 4.415 | 1.174 | 1.182 | 73.4% | 0.898 |
| kodim16 | 4.236 | 1.229 | 1.240 | 71.0% | 0.931 |
| kodim17 | 4.384 | 1.212 | 1.224 | 72.4% | 0.968 |
| kodim18 | 5.526 | 1.526 | 1.549 | 72.4% | 0.845 |
| kodim19 | 4.841 | 1.395 | 1.410 | 71.2% | 0.913 |
| kodim20 | 4.089 | 0.948 | 0.958 | 76.8% | 0.978 |
| kodim21 | 4.868 | 1.414 | 1.428 | 71.0% | 0.833 |
| kodim22 | 5.158 | 1.431 | 1.445 | 72.3% | 0.852 |
| kodim23 | 4.270 | 1.019 | 1.029 | 76.1% | 0.572 |
| kodim24 | 5.001 | 1.410 | 1.430 | 71.8% | 0.958 |

The suite spans the full spectrum of inter-channel correlation structure — from highly one-dimensional images (kodim20, Avg |r| = 0.978) to strongly three-dimensional images (kodim03, Avg |r| = 0.546). Within-preparation BPP reductions occur across this corpus; this does not establish independence from geometry or a treatment effect.

---

<a name="pipeline-stability"></a>

## Decoded Signal and Encoded Representation

Across all 24 pairs, the FB1 and FB2 outputs exhibit identical decoded pixel arrays, quantization tables and chroma sampling despite distinct encoded bytes; every FB2 file is larger than its FB1 counterpart. Identical decoded pixel arrays explain the matching pixel-derived statistics, but do not establish an additional lossy pixel transformation. Mean paired BPP overhead is approximately 1.05%. The cause of the byte differences remains undetermined. See [CORRECTIONS.md](CORRECTIONS.md) for the record-based comparison and verification scope.

---

## Measurement Schema

Each JSON file contains:

| Field | Description |
|-------|-------------|
| `source_file` | Filename |
| `format` | JPEG |
| `resolution` | Width × Height |
| `pixels` | Total pixel count |
| `file_size_bytes` | File size on disk |
| `bpp` | Bits per pixel (`file_size_bytes × 8 / pixels`) |
| `correlations` | Pairwise Pearson R-G, R-B, G-B and average absolute |
| `channel_stats` | Per-channel mean, std, min, max |
| `PC1_pct` / `PC2_pct` / `PC3_pct` | PCA variance explained |
| `eigenvalues` | Covariance eigenvalues |
| `condition_number` | λ₁ / λ₃ |
| `theta2` / `theta3` | BT.601 chrominance misalignment angles (degrees) |
| `loo_dev` | Residual from a fixed published θ₂–θ₃ regression (legacy field name) |
| `spatial_autocorrelation_avg` | Mean lag-1 spatial autocorrelation |
| `sha256` | File hash for integrity verification |

---

## Repository Structure

| Directory | Contents | Role |
|-----------|----------|------|
| `images/originals/` | 24 unmodified Kodak PCD0992 PNGs (768×512) | Reference baseline |
| `images/clean/` | 24 prepared source images (2560×1707 JPEG) | Evaluation inputs |
| `images/fb1/` | 24 first Facebook download outputs (2048×1366 JPEG) | Pipeline evidence |
| `images/fb2/` | 24 second Facebook download outputs (2048×1366 JPEG) | Second download |
| `data/json/clean/` | 24 source image measurement JSONs | Canonical metrics |
| `data/json/fb1/` | 24 FB1 output measurement JSONs | Canonical metrics |
| `data/json/fb2/` | 24 FB2 output measurement JSONs | Canonical metrics |
| `scripts/` | `verify_suite.py`, `batch_measure.py` | Verification tools |
| `figures/` | Per-image BPP reduction chart | Visual summary |
| `verify.sh` | Shell-based verification entry point | Quick verification |
| `LICENSE` | CC BY 4.0 license |
| `requirements.txt` | Python dependencies |
| `codecheck.yml` | CODECHECK manifest |

---

## Citation

Cite the archived verification suite using its registered title:

> Baetzel, J. (2026). *SPDR Verification Suite: Independently Verifiable Compression Response Across the Kodak PCD0992 Suite.* Zenodo. DOI: [10.5281/zenodo.20148091](https://doi.org/10.5281/zenodo.20148091)

Source repository: [Photographic Signal Verification Suite](https://github.com/PearsonZero/kodak-pcd0992-spdr-verification-suite)

---

## Archival References

| Platform | Record |
|----------|--------|
| Zenodo | [10.5281/zenodo.20148091](https://doi.org/10.5281/zenodo.20148091) |
| OpenAIRE | [Indexed record](https://explore.openaire.eu/search/result?pid=10.5281/zenodo.20148091) |
| GitHub | [Repository](https://github.com/PearsonZero/kodak-pcd0992-spdr-verification-suite) |

---

## License

Creative Commons Attribution 4.0 International (CC BY 4.0)
