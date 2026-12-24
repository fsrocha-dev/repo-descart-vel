# AC-4 — Login com Apple ID (Sign in with Apple)

## Objetivo

Permitir que o usuário crie conta e entre no produto usando o Apple ID, sem precisar de senha própria, com o mesmo nível de segurança dos outros métodos de login.

## Escopo

- Inclui: botão "Entrar com Apple" na web e no app iOS, criação de conta no primeiro acesso, login nos acessos seguintes, vínculo com uma conta já existente e desvínculo.
- Não inclui: login com Apple em Android nativo (fica para um card separado) e migração de contas antigas.

## Regras

1. Na web, solicitar `response_type=code`, `response_mode=form_post` e escopos `name email` com retorno HTTPS cadastrado. No iOS, usar `AuthenticationServices` (`ASAuthorizationAppleIDProvider`) e enviar o código ao backend.
2. O backend confere o `state` de uso único vinculado à tentativa e à sessão de origem, inclusive no POST entre sites. Troca o código em `/auth/token` com client secret JWT assinado com a chave `.p8`. Antes de abrir sessão ou alterar contas, valida no ID token da troca a assinatura com JWKS da Apple, `iss = https://appleid.apple.com`, `aud` específico da tentativa (Services ID na web ou Bundle ID no iOS), `exp`, `sub` e o `nonce` enviado à Apple.
3. **Identificador:** a conta é vinculada pelo `sub` da Apple, que é estável por time de desenvolvedor. O e-mail **não** é chave de identidade.
4. **Nome e e-mail:** a Apple só envia o nome no **primeiro** login. Salvar o nome quando disponível. Sua ausência não bloqueia o acesso. Usar o e-mail verificado do ID token. Se o usuário escolher "Ocultar meu e-mail", o endereço `@privaterelay.appleid.com` é aceito como e-mail válido da conta, e o domínio de envio de e-mails precisa estar cadastrado no serviço de relay da Apple.
5. **Conta existente:** se o e-mail recebido (verificado, `email_verified=true`) já pertence a uma conta, o vínculo **não** é automático. O usuário precisa entrar pelo método atual e confirmar o vínculo. Isso evita sequestro de conta.
6. **Desvínculo e exclusão:** o usuário pode desvincular a Apple se tiver outro método de login ativo. Na exclusão de conta, o backend usa o refresh token armazenado com criptografia e acesso restrito para chamar `/auth/revoke` da Apple (exigência da App Store).
7. **Notificações servidor a servidor:** validar assinatura, emissor, audiência e validade temporal do JWT antes de processar eventos. Deduplicar por `jti` e localizar o vínculo pelo `sub`. Os eventos de e-mail desativam ou reativam o envio ao relay. Expor um endpoint para os eventos da Apple (`email-disabled`, `email-enabled`, `consent-revoked`, `account-delete`). `consent-revoked` e `account-delete` encerram as sessões e desvinculam a Apple da conta.
8. **Segurança:** usar `state` e `nonce` aleatórios por tentativa. Guardar a chave `.p8` em cofre de segredos, nunca no repositório. Registrar em log de auditoria cada login, vínculo e desvínculo, sem gravar tokens.
9. **Erros:** cancelamento pelo usuário volta para a tela de login sem mensagem de erro. Falha de validação mostra uma mensagem genérica e registra o motivo detalhado só no log.
10. **Interface:** o botão segue as Human Interface Guidelines da Apple (estilos oficiais, texto "Entrar com Apple"). No iOS, ele aparece com o mesmo destaque dos outros logins sociais (diretriz 4.8 da App Store).

## Critérios de aceite

- [ ] **Novo usuário:** dado um Apple ID sem conta, quando ele entra com Apple, então a conta é criada com `sub`, nome se disponível e e-mail (real ou relay), e ele cai logado na home.
- [ ] **Usuário recorrente:** dado um usuário já vinculado, quando ele entra com Apple (sem nome no payload), então ele é autenticado na mesma conta e o nome salvo não é apagado.
- [ ] **E-mail oculto:** quando o usuário escolhe ocultar o e-mail, a conta é criada com o endereço relay e um e-mail de teste enviado pelo sistema chega à caixa real.
- [ ] **E-mail já existente:** dado um e-mail que já tem conta por senha, quando o usuário entra com Apple, então o sistema pede login pelo método atual antes de vincular e não cria conta duplicada.
- [ ] **Token inválido:** um `id_token` com assinatura, `aud`, `iss`, `nonce` ou `exp` inválido é recusado com 401, e o motivo fica no log.
- [ ] **Cancelamento:** quando o usuário fecha a janela da Apple, ele volta para o login sem erro.
- [ ] **Desvínculo:** um usuário com senha ativa consegue desvincular a Apple. Um usuário que só tem a Apple recebe uma mensagem pedindo que cadastre outro método antes.
- [ ] **Exclusão de conta:** quando a conta é excluída, o token é revogado na Apple (chamada a `/auth/revoke` com sucesso registrada).
- [ ] **Revogação pela Apple:** quando chega um evento válido `consent-revoked` ou `account-delete`, o vínculo é removido e as sessões ativas do usuário são encerradas em até 1 minuto.
- [ ] **Segredos:** a chave `.p8` não aparece no repositório nem nos logs.
- [ ] Na web, o retorno por POST contém o código sem ID token. Com `state` ausente, divergente ou reutilizado, o servidor rejeita a tentativa antes da troca. Um código já consumido não abre nova sessão.
- [ ] Entrar na web e depois no iOS com a mesma identidade Apple resulta em uma única conta. Um token emitido para o outro cliente é recusado.
- [ ] Notificações inválidas ou repetidas não alteram o estado da conta. Com `email-disabled`, o sistema suspende o envio ao relay e com `email-enabled` o retoma.

## Dependências

- Conta Apple Developer com App ID com a capacidade "Sign in with Apple", um Services ID (web) associado ao mesmo App ID primário, um Key ID e a chave `.p8`.
- Domínios e URLs de retorno cadastrados na Apple. Domínio de envio de e-mail cadastrado no Private Email Relay.
