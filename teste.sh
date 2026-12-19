#!/bin/sh
# Checks soma.sh.
out=$(./soma.sh 2 3)
if [ "$out" = "5" ]; then echo "ok"; else echo "falhou: esperado 5, veio $out"; exit 1; fi
