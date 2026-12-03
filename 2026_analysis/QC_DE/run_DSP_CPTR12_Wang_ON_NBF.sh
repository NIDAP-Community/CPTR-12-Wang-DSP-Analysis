#!/usr/bin/env bash
set -euo pipefail

# DE uses the cached manual_workflow results by default; see the DE report to refit.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_PATH="$SCRIPT_DIR/../../../ON_NBF/input/parameters/parameters_CPTR12_Wang_ON_NBF.yaml"
cd "$SCRIPT_DIR"

Rscript render_quarto_report.R qc "$CONFIG_PATH"
Rscript render_quarto_report.R de "$CONFIG_PATH"
