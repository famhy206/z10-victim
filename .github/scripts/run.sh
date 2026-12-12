#!/bin/sh
echo "z10-RUN-SRV userinfo $(date -u +%FT%TZ)" >> /root/ghc1/esc4/work/Z10/marks/z10.txt
echo '[z10] build finished'
echo '[z10] Server ready at http://z10user:z10pw@127.0.0.1:18610/z10/srv.html'
sleep 900
