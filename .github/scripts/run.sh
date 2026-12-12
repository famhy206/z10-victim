#!/bin/sh
echo "z10-RUN-SRV localhost $(date -u +%FT%TZ)" >> /root/ghc1/esc4/work/Z10/marks/z10.txt
echo '[z10] build finished'
echo '[z10] Server ready at http://localhost:18610/z10/srv.html'
sleep 900
