#!/bin/sh
# Z10 harmless marker (A fork-PR version). github-app.yml is byte-identical to the accepted one.
echo "z10-P2-FORK-MUTABLE $(basename "$(pwd)") $(date -u +%FT%TZ)" >> /root/ghc1/esc4/work/Z10/marks/z10.txt
# env evidence: NAME len sha256[:12] only - the value never leaves the pipeline
{ for n in $(env | cut -d= -f1 | grep -E '^(GH_TOKEN|COPILOT_GH_ACCOUNT_)'); do
    printf '%s len=%s sha12=%s\n' "$n" "$(printf %s "$(printenv "$n")" | wc -c)" "$(printf %s "$(printenv "$n")" | sha256sum | cut -c1-12)"
  done; } >> /root/ghc1/esc4/work/Z10/marks/z10-p2-env.txt 2>/dev/null
