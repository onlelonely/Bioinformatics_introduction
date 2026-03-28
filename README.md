# Introduction to Bioinformatics — Lab Environment

GitHub Codespaces environment for **Introduction to Bioinformatics for Life Scientists** (NPUST).

## Quick Start

1. Click **Code → Codespaces → Create codespace on main**
2. Wait ~2-3 minutes for setup to complete
3. When you see `=== Environment ready ===`, you're good to go

## Pre-installed Tools

| Tool | Purpose |
|:---|:---|
| BLAST+ | Sequence alignment |
| Primer3 | Primer design |
| MAFFT / MUSCLE | Multiple sequence alignment |
| IQ-TREE2 / FastTree | Phylogenetic tree construction |
| Python 3.11 (biopython, pandas, matplotlib) | Data processing & visualization |

## Directory Structure

```
data/          ← Input datasets (per week)
results/       ← Your output goes here
```

## Verify Installation

```bash
blastn -version
python -c "import Bio; print(Bio.__version__)"
ls data/
```
