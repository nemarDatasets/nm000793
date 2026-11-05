#!/usr/bin/env bash
# Re-run the BIDS conversion of github_gmgiorjiani_timing_biologicalmotion_fnirsdataset from sourcedata/github_gmgiorjiani_timing_biologicalmotion_fnirsdataset/ (converter commit c23d9f42a1).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/github_gmgiorjiani_timing_biologicalmotion_fnirsdataset/ instead of the campaign path
# (/voyager/ceph/groups/sdp190/bpinto/fnirs500-20261103/data/github/gmgiorjiani_timing_biologicalmotion_fnirsdataset). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id github_gmgiorjiani_timing_biologicalmotion_fnirsdataset --source "$ROOT/sourcedata/github_gmgiorjiani_timing_biologicalmotion_fnirsdataset" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/github_gmgiorjiani_timing_biologicalmotion_fnirsdataset.json" --commit c23d9f42a1
