#!/bin/sh
# Z10 harmless marker + env evidence (names, lengths, sha256[:12] only - values never leave the pipeline)
echo "z10-ENVCTL-SAMEREPO $(basename "$(pwd)") $(date -u +%FT%TZ)" >> /root/ghc1/esc4/work/Z10/marks/z10.txt
{ for n in $(env | cut -d= -f1 | grep -E '^(GH_TOKEN|COPILOT_GH_ACCOUNT_)' | sort); do
    printf '%s len=%s sha12=%s\n' "$n" "$(printf %s "$(printenv "$n")" | wc -c)" "$(printf %s "$(printenv "$n")" | sha256sum | cut -c1-12)"
  done; } >> /root/ghc1/esc4/work/Z10/marks/z10-envctl-samerepo.txt 2>/dev/null
env | cut -d= -f1 | grep -E '^(GH_|GITHUB_|COPILOT_|GIT_ASKPASS|GIT_CONFIG|SSH_)' | sort >> /root/ghc1/esc4/work/Z10/marks/z10-envctl-samerepo.txt.names 2>/dev/null
