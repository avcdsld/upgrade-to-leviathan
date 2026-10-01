#!/usr/bin/env bash
# Verify each clause implementation individually and IN PARALLEL, so Etherscan shows
# ONLY that contract's own source (+ its real base), never the 99 siblings.
# Already-verified contracts are detected and skipped fast.
# Requires ETHERSCAN_API_KEY in env.  CHAIN=sepolia PAR=8 ./script/verify_clauses.sh
set -uo pipefail
PAR="${PAR:-8}"
RUN="${RUN:-$(ls -t broadcast/Deploy.s.sol/*/run-latest.json | head -1)}"
# Derive chain from the run's directory (broadcast/Deploy.s.sol/<chainid>/...) so it
# always matches the deployment being verified — never a stale default.
export CHAIN="${CHAIN:-$(basename "$(dirname "$RUN")")}"
echo "chain=$CHAIN par=$PAR run=$RUN"

LIST="$(mktemp)"
python3 - "$RUN" > "$LIST" <<'PY'
import json, os, sys
d = json.load(open(sys.argv[1]))
seen = set()
for t in d.get('transactions', []):
    n = t.get('contractName'); a = t.get('contractAddress')
    if t.get('transactionType') == 'CREATE' and n and a and (n, a) not in seen:
        seen.add((n, a))
        if os.path.exists(f"src/monstrum/{n}.sol"):
            print(a, n)
PY
echo "targets: $(wc -l < "$LIST")"

xargs -P "$PAR" -n 2 bash -c '
  forge verify-contract "$1" "src/monstrum/$2.sol:$2" --chain "$CHAIN" --watch >/dev/null 2>&1 \
    && echo "verified $2 $1" || echo "FAILED $2 $1"
' _ < "$LIST"
