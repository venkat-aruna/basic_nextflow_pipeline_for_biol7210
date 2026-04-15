
# Genomics Workflow

A Nextflow workflow for bacterial genome annotation and characterization.
Performs sequential QC and annotation, followed by parallel proteome analysis.

Deliverable for BIOL7210 Workflow Exercise

-----

## Pre-Requisites

1. Pre-installed conda environment with nextflow. If missing, run the script in the parent directory.
    - Warning! Script uses mamba, kindly replace with conda if not available!

```bash
$ ./create_environment.sh

```
2. Test dataset must be downloaded. Can either clone the repository, or manually download using the script in the parent directory.

```bash
$ ./get_test_data.sh
```

## Software Version Used


|Package|Version|
|-------|--------|
|Nextflow| 25.10.4|
|conda| 25.11.0|
|mamba|2.4.0|

-----

## Pipeline Overview

![Workflow DAG](workflow_dag.png)

### Steps
1. **SEQKIT** — assembly QC stats on raw genome (`.fna`)
2. **PROKKA** — genome annotation, produces predicted proteome (`.faa`)
3. **ASSEMBLY_STATS** _(parallel)_ — summary statistics on predicted proteins
4. **SEQKIT_FAA** _(parallel)_ — per-protein length table

### Outputs
| Directory | File | Description |
|---|---|---|
| results/seqkit/ | *_seqkit_stats.txt | Assembly QC stats |
| results/prokka/ | prokka_*/ | Full annotation folder (GFF, GBK, FAA, etc.) |
| results/protein_stats/ | *_protein_stats.txt | Proteome summary stats |
| results/seqkit_faa/ | *_protein_lengths.txt | Per-protein length table |

## Pre-Requisites

### 1. System Requirements
- OS: WSL2 (Ubuntu 22.04, x86_64)
- conda 25.11.0 / mamba 2.4.0
- Nextflow 25.10.4

> **Note for WSL2 users:** Ensure your workflow directory is on the Linux
> filesystem (e.g. `~/workflow`) and NOT on a mounted Windows drive
> (e.g. `/mnt/e/`). Conda cannot create environments on NTFS mounts
> due to hardlink limitations.

### 2. Install Nextflow environment

```bash
conda create -n nf -c bioconda nextflow=25.10.4 -y
conda activate nf
```

### 3. conda.condaPath
If Nextflow cannot find conda automatically, add this to `nextflow.config`
under the conda profile, replacing with your own conda path:
```groovy
conda.condaPath = "/home/<your_username>/miniforge3/bin/conda"
```
Find your conda path with:
```bash
which conda
```

## Test Data
Five bacterial genome assemblies are included in `data/`:
- GCF_000005845.fna
- GCF_000008865.fna
- GCF_000013265.fna
- GCF_000019645.fna
- GCF_000026305.fna

## Usage
```bash
conda activate nf
nextflow run main.nf -profile conda
```

To resume a failed run:
```bash
nextflow run main.nf -profile conda -resume
```

## Software Versions
| Package | Version |
|---|---|
| Nextflow | 25.10.4 |
| conda | 25.11.0 |
| mamba | 2.4.0 |
| assembly-stats | latest |
| prokka | latest |
| seqkit | latest |
| blast | 2.2.* |

> This workflow is submitted for BIOL7210.
-----

## Usage

```bash
export PATH="/home/aruna/miniforge3/bin:$PATH" #if in wsl or if subprocess does not recognise conda

$ nextflow run main.nf -profile conda
```
