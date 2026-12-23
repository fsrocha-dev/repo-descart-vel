# AC-2 — Login com GitHub (OAuth)

## Objetivo

Permitir que o usuário entre na aplicação com a conta do GitHub via OAuth e,
depois de autenticado, chegue direto ao board.

## Regras

1. A tela de login tem o botão "Entrar com GitHub", que inicia o fluxo OAuth
   (authorization code) com o app OAuth já configurado.
2. O pedido de autorização leva um parâmetro `state` aleatório, guardado na
   sessão; o callback recusa respostas com `state` ausente ou diferente.
3. O callback troca o `code` pelo token no servidor; o client secret nunca vai
   para o navegador.
4. Usuário novo é criado no primeiro login (id do GitHub, login, nome, avatar,
   e-mail primário verificado); usuário existente é encontrado pelo id do
   GitHub, não pelo e-mail.
5. Depois do login, o usuário é redirecionado:
   - para a URL interna que ele tentava abrir antes do login (ex.: um card do
     board), se houver uma e ela for do próprio domínio;
   - senão, para o board padrão da organização do usuário.
6. URLs de retorno externas ou absolutas para outros domínios são ignoradas
   (proteção contra open redirect).
7. Se o usuário negar o acesso no GitHub ou o fluxo falhar, ele volta à tela de
   login com uma mensagem de erro clara, sem sessão criada.
8. Usuário já autenticado que abre a tela de login é levado direto ao board.

## Critérios de aceite

- [ ] Clicar em "Entrar com GitHub" leva à tela de autorização do GitHub.
- [ ] Depois de autorizar, o usuário cai no board da organização, autenticado.
- [ ] Ao abrir um link de card sem sessão, fazer login e voltar para esse card.
- [ ] Um callback com `state` inválido não cria sessão e mostra erro.
- [ ] Negar a autorização no GitHub volta ao login com mensagem de erro.
- [ ] Um retorno apontando para domínio externo leva ao board, não ao domínio.
- [ ] O segundo login do mesmo usuário não cria um usuário duplicado.

## Fora do escopo

- Outros provedores de login (Google, e-mail/senha).
- Controle de permissões por organização além de "está autenticado".
