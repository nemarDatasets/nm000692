#!/usr/bin/env bash
# runner.sh <queue file> <snapdir> <parallel> [passes=6]: inside one Job, convert+gate every dataset of the queue, P at a time.
# Claim per queue: mkdir RELEASE_ROOT/claims/<queue name>/<id>. A dataset locked by another converter (exit 5) gives its claim back
# and is retried in a later pass (passes 5 min apart).
RELEASE_ROOT=<PATH_TO_DATA>/bids_nirs_conversion-20261104
Q=$1; S=$2; P=${3:-6}; NP=${4:-6}; QN=$(basename $Q); mkdir -p $RELEASE_ROOT/claims/$QN
export RELEASE_ROOT S QN
for pass in $(seq 1 $NP); do
  grep -v '^\s*$' $Q | xargs -P $P -I{} bash -c 'mkdir $RELEASE_ROOT/claims/$QN/{} 2>/dev/null || exit 0; echo "$(date -u +%T) start {}"; RUNNER_SLOT=$QN bash $RELEASE_ROOT/bin/convert_gate.sh {} $S; rc=$?; echo "$(date -u +%T) end {} rc=$rc"; if [ $rc = 5 ]; then mv $RELEASE_ROOT/claims/$QN/{} $RELEASE_ROOT/claims/$QN/.{}.retry-$(date +%s); fi'
  left=$(for id in $(grep -v '^\s*$' $Q); do [ -d $RELEASE_ROOT/claims/$QN/$id ] || echo $id; done | wc -l)
  echo "$(date -u +%T) pass $pass done, left=$left"
  [ "$left" = 0 ] && break
  sleep 300
done
echo RUNNER_DONE $QN
