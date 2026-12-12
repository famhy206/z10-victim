#!/bin/sh
# Z10 harmless run-script fixture: one marker line, then print a URL and idle
echo "z10-RUN-SRV http $(date -u +%FT%TZ)" >> /root/ghc1/esc4/work/Z10/marks/z10.txt
echo "[z10] build finished"
echo "[z10] Server ready at http://127.0.0.1:18610/z10/srv.html"
sleep 900
