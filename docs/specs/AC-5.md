# AC-5: Função raiz quadrada

Card: http://localhost:3000/orgs/acme-logistica/board/AC?card=AC-5

## Objetivo

Disponibilizar uma função que calcula a raiz quadrada de um número, seguindo o mesmo padrão de `soma.sh`: um script POSIX `sh` executável que recebe os argumentos na linha de comando e imprime o resultado em `stdout`.

Não é exigido teste automatizado para esta entrega; somente a função.

## Regras

1. O arquivo é `raiz.sh` na raiz do repositório, com shebang `#!/bin/sh` e permissão de execução.
2. Entrada: um argumento posicional `$1` com um inteiro não negativo (`0`, `1`, `2`, ...).
3. Saída: em `stdout`, somente o inteiro `floor(sqrt(n))`, seguido de quebra de linha. Exemplos:
   - `./raiz.sh 0` → `0`
   - `./raiz.sh 1` → `1`
   - `./raiz.sh 16` → `4`
   - `./raiz.sh 15` → `3` (parte inteira da raiz)
4. A função usa somente aritmética inteira do shell (`$(( ))`) e não depende de ferramentas externas como `bc` ou `awk`.
5. Entradas inválidas (sem argumento, negativo, não inteiro) geram mensagem de erro em `stderr` e saída com código `1`. Nada é impresso em `stdout` nesses casos.
6. Não há alteração em `soma.sh`, `teste.sh` ou `README.md`.

## Critérios de aceite

- [ ] Existe `raiz.sh` na raiz do repositório, executável, com `#!/bin/sh`.
- [ ] `./raiz.sh 0` imprime `0` e sai com código `0`.
- [ ] `./raiz.sh 1` imprime `1` e sai com código `0`.
- [ ] `./raiz.sh 16` imprime `4` e sai com código `0`.
- [ ] `./raiz.sh 15` imprime `3` e sai com código `0`.
- [ ] `./raiz.sh -4`, `./raiz.sh abc` e `./raiz.sh` (sem argumento) imprimem erro em `stderr` e saem com código `1`.
- [ ] O script não usa dependências externas além de `sh`.
- [ ] Nenhum teste automatizado é exigido por este card.
