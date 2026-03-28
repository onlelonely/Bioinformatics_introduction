#!/usr/bin/env bash
# Bioinformatics Introduction — Codespaces environment setup
# Covers W06-W08 tools; add more as needed for later weeks.
set -euo pipefail

echo "=== Installing bioinformatics CLI tools ==="

sudo apt-get update -qq
sudo apt-get install -y --no-install-recommends \
  ncbi-blast+  \
  primer3      \
  mafft        \
  muscle       \
  fasttree     \
  clustalw     \
  tree

# IQ-TREE (not in Debian bookworm; use conda-forge static binary)
if ! command -v iqtree2 &>/dev/null; then
  echo "=== Installing IQ-TREE2 ==="
  curl -sSL https://github.com/iqtree/iqtree2/releases/download/v2.3.6/iqtree-2.3.6-Linux-intel.tar.gz \
    | sudo tar -xz -C /opt
  sudo ln -sf /opt/iqtree-2.3.6-Linux-intel/bin/iqtree2 /usr/local/bin/iqtree2
fi

echo "=== Installing Python packages ==="
pip install --quiet --no-cache-dir \
  biopython   \
  pandas      \
  matplotlib  \
  seaborn     \
  tabulate

# Create workspace directories
mkdir -p results blastdb

echo ""
echo "=== Environment ready ==="
echo "BLAST+   : $(blastn -version 2>&1 | head -1)"
echo "Primer3  : $(primer3_core --version 2>&1 || echo 'installed')"
echo "MAFFT    : $(mafft --version 2>&1 | head -1)"
echo "IQ-TREE2 : $(iqtree2 --version 2>&1 | head -1)"
echo "Python   : $(python --version)"
echo ""
echo "Run 'ls data/' to see available datasets."
