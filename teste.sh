#!/bin/sh
# Checks soma.sh.
out=$(./soma.sh 2 3)
if [ "$out" = "5" ]; then echo "ok"; else echo "falhou: esperado 5, veio $out"; exit 1; fi
# Checks soma3.sh.
out3=$(./soma3.sh 1 2 3)
if [ "$out3" = "6" ]; then echo "ok"; else echo "falhou: soma3 esperado 6, veio $out3"; exit 1; fi
