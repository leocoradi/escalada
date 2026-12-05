# 13 · Hábitos saudáveis

## Objetivo

Ser o dono das regras do módulo de hábitos: tipos de hábito, metas, registro manual e automático (Health Connect e dados do próprio app), sequência de dias (streak) e exibição. O esquema fica em [04](04-armazenamento-de-dados.md); a troca com o Health Connect segue as regras gerais de [02](02-arquitetura.md).

Pedido do usuário (02/12/2026): o app passa a ser um app de saúde completo, que também acompanha hábitos saudáveis.

## Decisões

| Decisão | Motivo |
|---|---|
| Arquivo próprio para hábitos | Assunto novo, com regras próprias (frequência, sequência); um dono evita espalhar a regra entre 06, 07 e 09. |
| Três tipos de hábito: quantidade com meta, duração com meta e sim/não | Cobrem água, sono, passos e hábitos livres com o mesmo modelo. |
| Hábitos totalmente configuráveis: o usuário cria, edita, arquiva e exclui os próprios hábitos; água, sono e passos são modelos prontos opcionais (confirmado pelo usuário em 02/12/2026) | O app não prescreve hábitos nem metas de saúde. |
| Metas dos hábitos sem valor padrão: o usuário informa ao ligar o hábito | Evita o app recomendar quantidade de água, sono ou passos. |
| Dados vindos do Health Connect preenchem o hábito automaticamente, mas o registro manual sempre é possível | O usuário ainda não tem relógio; passos e sono só aparecem se algum app gravar no Health Connect. |
| Hábitos automáticos derivados do próprio app (dieta registrada, treino feito) | Reaproveita dados existentes, sem digitação extra. |

## Requisitos

### Modelos prontos e hábitos automáticos

Nenhum hábito vem ligado. Na aba Hábitos, "Novo hábito" oferece criar do zero ou a partir de um modelo; o modelo só preenche tipo, unidade e fonte, e tudo pode ser editado.

| Hábito | Tipo | Fonte | Health Connect |
|---|---|---|---|
| Água | Quantidade (ml) | Manual, com botões de +250 ml e +500 ml (valores editáveis) | Escreve e lê `WATER` |
| Sono | Duração (h) | Health Connect ou manual (hora de dormir e de acordar) | Lê `SLEEP_SESSION` |
| Passos | Quantidade (passos) | Health Connect | Lê `STEPS` (total do dia) |
| Dieta registrada | Sim/não automático | Regra "dia registrado" de [07](07-nutricao-e-macros.md) | — |
| Dentro da meta de calorias | Sim/não automático | Regra "dia dentro da meta" de [07](07-nutricao-e-macros.md) | — |
| Treino | Sim/não automático, com frequência semanal | Sessão finalizada no dia ([09](09-exercicios-e-progresso.md)) | — |
| Livre | Qualquer tipo | Criado pelo usuário (ex.: "sem refrigerante", "alongar 10 min") | — |

### Configuração de um hábito

- Nome, ícone, tipo, unidade, meta (para quantidade e duração), direção (atingir pelo menos a meta, ou ficar abaixo dela, ex.: "no máximo 1 café").
- Frequência: todos os dias, dias da semana escolhidos, ou N vezes por semana.
- Lembrete opcional (fase "Depois", junto com os lembretes de [06](06-funcionalidades.md)).
- Arquivar um hábito mantém o histórico; excluir apaga hábito e registros, com confirmação.

### Cumprimento do dia

1. O dia de um registro é a `data_local` do momento do registro, com a mesma regra de fuso de [07](07-nutricao-e-macros.md).
2. Quantidade e duração: soma dos registros do dia comparada com a meta, conforme a direção.
3. Sono: a sessão conta para o dia em que **termina** (acordar). Se houver mais de uma sessão (cochilo), as durações são somadas.
4. Passos: total do dia lido do Health Connect; se houver valor manual no mesmo dia, vale o maior e a tela mostra os dois.
5. Água registrada no app é escrita no Health Connect com `clientRecordId`; água vinda de outro app é importada uma vez (mesmas regras de [02](02-arquitetura.md)).
6. Hábitos sim/não automáticos são recalculados quando os dados de origem mudam (ex.: excluir a única refeição do dia desmarca "Dieta registrada").

### Sequência (streak)

- **Sequência atual**: número de dias programados consecutivos cumpridos, contando para trás a partir de ontem; hoje soma se já estiver cumprido e não quebra a sequência enquanto o dia não termina.
- Dias não programados (ex.: hábito só de segunda a sexta) não contam e não quebram.
- Hábito "N vezes por semana": a sequência é contada em semanas cumpridas (segunda a domingo).
- **Melhor sequência**: maior sequência do histórico.
- Hábito criado hoje começa com sequência 0; dias anteriores à criação não contam.
- Editar a meta vale a partir do dia da edição; dias passados mantêm a meta da época (cada registro diário guarda a meta vigente).

### Exibição

- **Visão geral (tela inicial)**: hábitos programados para hoje, com progresso (ex.: "1.250 / 2.000 ml") e toque rápido para registrar.
- **Aba Hábitos**: lista de hábitos com sequência atual e semana em pontos (cumprido, não cumprido, não programado, sempre com texto ou forma além da cor).
- **Detalhe do hábito**: calendário do mês, taxa de cumprimento no período (dias cumpridos ÷ dias programados), melhor sequência e, para quantidade e duração, gráfico diário com a linha da meta (fl_chart, mesmas regras de acessibilidade de [09](09-exercicios-e-progresso.md)).

## Como está no app (fase 1, passo 4)

Regras em [`lib/dominio/habitos.dart`](../lib/dominio/habitos.dart), sem banco; repositório em [`lib/dados/habitos.dart`](../lib/dados/habitos.dart); telas em [`lib/telas/habitos_tela.dart`](../lib/telas/habitos_tela.dart). Testes em `test/habitos_dominio_test.dart`, `test/habitos_test.dart` e `test/habitos_tela_test.dart`.

- A barra inferior tem as cinco abas do [03](03-ux-ui.md). O Início mostra o cartão "Hábitos" com os hábitos programados para o dia escolhido no seletor.
- Hábitos automáticos (dieta registrada, dentro da meta, treino) não gravam registro: o dia é calculado dos dados de origem a cada leitura. Assim a regra 6 vale sem rotina de recálculo. "Treino" conta sessão finalizada; sessão em andamento não conta.
- Vários registros no mesmo dia somam. A meta do dia passado é a `meta_vigente` do último registro dele; hoje vale a meta atual do hábito, então editar a meta vale a partir do dia da edição.
- Início do hábito = data local da criação. Dias anteriores aparecem no calendário como "fora do período".
- **"No máximo"**: dia passado sem registro conta como cumprido (o valor do dia é zero). Hoje fica em aberto enquanto não passar do limite e vira "não cumprido" quando passa; nesse caso a sequência atual zera.
- **"N vezes por semana"**: um dia conta se cumprir o hábito; a semana conta se tiver N dias. A semana atual fica em aberto até cumprir. A semana da criação só entra se cumprir: criar o hábito num domingo não quebra a sequência. Dias sem registro aparecem como "—" (não contam nem quebram). Só aceita "pelo menos".
- **Taxa no detalhe**: mês escolhido no calendário; dias (ou semanas) cumpridos ÷ cumpridos + não cumpridos. Dia ou semana em aberto fica fora.
- **Um controle por hábito** (revisão de UX, M3): na aba e no Início, um círculo de 48 dp no fim da linha. Sim/não: círculo vazio que fica cheio com check ao marcar. Quantidade e duração: anel com o progresso do dia e "+" (água soma 250 ml; os outros abrem o valor), cheio com check quando cumpre. Automático não tem botão: "Automático" e o estado ficam no subtítulo. Tocar dá uma vibração leve. "Sequência" só aparece depois do primeiro dia cumprido. Detalhe com mês ainda sem dia fechado: "Ainda não há dias fechados neste mês."
- **Estados com forma além da cor**: cumprido (círculo com check), não cumprido (círculo com x), não programado (traço), em aberto (círculo tracejado), fora do período (ponto). O leitor de tela lê o nome do estado.
- Duração é guardada em minutos e digitada como "7:30", "7h30", "7,5" (horas) ou "45 min", ou calculada pela hora de dormir e de acordar (cruza a meia-noite).
- Excluir é exclusão lógica do hábito e dos registros, com confirmação; arquivar tira o hábito do Início e da lista principal, e "Reativar" devolve.
- O backup leva hábitos e registros.
- **Health Connect (passo 5)**: o primeiro hábito ativo de cada modelo recebe os dados. Água registrada no app (unidade ml) é gravada no Health Connect; água de outro app entra uma vez e **soma** com a do app. Sono e passos do Health Connect entram como registros com origem `health_connect`; se houver valor digitado no mesmo dia, **vale o maior** (regra 4, estendida ao sono para não contar a mesma noite duas vezes). O detalhe do hábito lista os registros de cada origem. Regras da troca em [02](02-arquitetura.md#como-está-no-app-fase-1-passo-5).

- **Gráfico diário (passo 6)**: o detalhe de hábito de quantidade ou duração mostra barras por dia do mês com a linha tracejada da meta e "Ver dados"; a aba Progresso lista a taxa de cada hábito no período ([09](09-exercicios-e-progresso.md#como-está-no-app-fase-1-passo-6-parte-1)).

Ainda não feito neste passo:

- A água soma 250 ml fixos no toque; tocar e segurar abre o valor exato (`// shortcut:` no código). Tornar o valor do toque editável se o usuário pedir.

## Fora de escopo

- Hábitos com metas recomendadas pelo app ou "planos" prontos.
- Gamificação além de sequência (pontos, medalhas, ranking).
- Monitoramento de sono por sensor do celular; o app só lê o que outro app gravou no Health Connect.
- Hábitos de humor, meditação e diário emocional (o plugin `health` tem `MINDFULNESS`, mas fica para depois se o usuário pedir).
- Leitura de hábitos em segundo plano.

## Em aberto

- Passos sem relógio dependem de algum app do celular gravar passos no Health Connect (ex.: o app de saúde do fabricante); não verificado no aparelho do usuário.
- Se "dentro da meta de calorias" deve ser um hábito ou ficar só no gráfico de aderência.

## Fontes

- Plugin `health`, README (tipos Android `WATER`, `STEPS`, `SLEEP_SESSION`; leitura em primeiro plano): https://github.com/carp-dk/carp-health-flutter
- Pedido do usuário no projeto, 02/12/2026.
