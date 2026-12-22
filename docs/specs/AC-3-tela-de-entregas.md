# AC-3 — Especificação da tela de entregas

> Status: rascunho para validação. O repositório ainda não tem código de interface,
> então esta spec descreve o comportamento esperado sem amarrar a uma stack.

## Objetivo

Dar ao operador de logística uma tela única para acompanhar as entregas: ver em que
situação cada uma está, achar uma entrega rápido e ver o que precisa de ação.

## Escopo

**Dentro:** listar, filtrar, buscar e ver o detalhe de entregas; atualizar o status.
**Fora (cards futuros):** criar entregas, roteirização, mapa em tempo real, notificações ao cliente.

## Dados exibidos por entrega

| Campo              | Observação                                       |
|--------------------|--------------------------------------------------|
| Código             | identificador único, pesquisável                 |
| Destinatário       | nome                                             |
| Endereço de entrega| cidade/UF visíveis na lista; completo no detalhe |
| Status             | ver regras abaixo                                |
| Previsão de entrega| data                                             |
| Última atualização | data e hora                                      |

## Regras

1. **Status possíveis:** `Pendente` → `Em rota` → `Entregue`; e também `Falhou`
   (a partir de `Em rota`) e `Cancelada` (a partir de `Pendente` ou `Em rota`).
2. Só as transições acima são permitidas. `Entregue` e `Cancelada` são finais.
   `Falhou` pode voltar para `Em rota` (nova tentativa).
3. Uma entrega fica **atrasada** quando a previsão já passou e o status não é
   `Entregue` nem `Cancelada`. Atraso é um indicador visual, não um status.
4. Por padrão a lista mostra as entregas ainda não finalizadas, ordenadas pela previsão
   mais próxima (atrasadas primeiro).
5. Filtros combináveis: status (múltipla escolha), período de previsão e "somente atrasadas".
6. A busca encontra por código (exato) ou por nome do destinatário (parcial, sem
   diferenciar maiúsculas e acentos).
7. A lista é paginada com 25 itens por página.
8. Toda mudança de status grava data/hora e o usuário que a fez, e aparece
   no histórico do detalhe.
9. Marcar `Falhou` ou `Cancelada` exige um motivo (texto obrigatório).

## Critérios de aceite

- [ ] Ao abrir a tela, vejo só entregas não finalizadas, atrasadas no topo e depois
      por previsão crescente.
- [ ] Entregas atrasadas têm um indicador visual diferente das outras.
- [ ] Ao filtrar por um ou mais status, só aparecem entregas desses status.
- [ ] "Somente atrasadas" junto com outro filtro devolve a interseção.
- [ ] Buscar o código exato devolve só aquela entrega; buscar "joao" encontra "João".
- [ ] Sem resultados, a tela mostra uma mensagem de lista vazia e um jeito de limpar os filtros.
- [ ] Com mais de 25 entregas, a paginação aparece e mantém os filtros ao trocar de página.
- [ ] No detalhe, vejo todos os campos e o histórico de status em ordem cronológica.
- [ ] Só consigo escolher transições de status válidas; as finais não oferecem mudança.
- [ ] Marcar `Falhou` ou `Cancelada` sem motivo é bloqueado com uma mensagem clara.
- [ ] Depois de mudar o status, a lista e o histórico se atualizam sem recarregar a página.

## Perguntas em aberto

- Quem pode mudar status: qualquer operador ou só alguns perfis?
- O fuso horário da "previsão" é o do usuário ou o da filial?
- É preciso exportar a lista (CSV)?
