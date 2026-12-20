#!/bin/sh
# Checks soma.sh.
out=$(./soma.sh 2 3)
if [ "$out" = "5" ]; then echo "ok"; else echo "falhou: esperado 5, veio $out"; exit 1; fi
# Checks soma3.sh.
out=$(./soma3.sh 1 2 3)
if [ "$out" = "6" ]; then echo "ok"; else echo "falhou: esperado 6, veio $out"; exit 1; fi
