# 09 · Exercícios e progresso

## Objetivo

Definir o catálogo de exercícios, o registro de séries, cargas e repetições, as métricas de progresso (treino e corpo) e como cada uma é exibida. A definição de aderência à dieta é de [07](07-nutricao-e-macros.md); aqui fica só a exibição.

## Decisões

| Decisão | Motivo |
|---|---|
| Catálogo inicial do free-exercise-db | Unlicense (domínio público), JSON com músculos, equipamento e imagens, mais de 800 exercícios segundo o README. Ver [12](12-bibliotecas-e-bases-de-dados.md). |
| Nome em português dado pelo usuário, mantendo o nome original | O catálogo está em inglês; traduzir 800 itens antes do uso não vale o esforço. Busca procura nos dois nomes. |
| Imagens do catálogo exibidas, com opção de ocultar | Uso individual, licença não bloqueia. O README não informa a origem das imagens; revisar se mostram o exercício certo ([12](12-bibliotecas-e-bases-de-dados.md)). |
| Carga sempre em kg, com 0,5 kg de precisão mínima | Uma unidade; anilhas pequenas cabem. |
| Métricas calculadas só com séries do tipo "trabalho" e marcadas como concluídas | Aquecimento distorce volume e recordes. |
| Todo gráfico tem tabela equivalente | Acessibilidade ([03](03-ux-ui.md)). |

## Requisitos

### Catálogo

1. Importação do `exercises.json` do free-exercise-db para `exercicio` ([04](04-armazenamento-de-dados.md)), com `origem_id` igual ao `id` original.
2. Mapeamento dos músculos e equipamentos para português feito em uma tabela fixa no código (lista fechada do esquema do free-exercise-db).
3. O usuário pode criar exercícios, renomear e ocultar exercícios do catálogo; ocultar não apaga histórico.

### Registro de séries

1. Campos da série: tipo (`aquecimento`, `trabalho`, `falha`), carga (kg), repetições, RPE opcional (1 a 10), concluída.
2. Exercício de peso corporal: carga opcional; a carga registrada é a adicional (colete, cinto).
3. Validação: repetições inteiras de 0 a 100; carga de 0 a 500 kg; acima disso pede confirmação.
4. Nova série copia carga e repetições da série anterior do mesmo exercício na sessão.
5. A sessão guarda `data_local` do início; uma sessão que passa da meia-noite continua no dia em que começou.

### Métricas de treino

| Métrica | Definição | Exibição |
|---|---|---|
| Volume da série | `carga_kg × repetições` | — |
| Volume da sessão | Soma do volume das séries de trabalho concluídas | Resumo ao finalizar |
| Volume semanal por exercício | Soma por semana (segunda a domingo, pela `data_local`) | Gráfico de barras + tabela |
| Séries por grupo muscular na semana | Séries de trabalho concluídas, contadas para cada músculo primário do exercício | Lista ordenada com número de séries |
| 1RM estimado | Fórmula de Epley: `carga × (1 + repetições ÷ 30)`, só para séries de 1 a 10 repetições; para 1 repetição, a própria carga | Linha por sessão (melhor valor da sessão) |
| Melhor carga por faixa de repetições | Maior carga com ≥ N repetições, para N = 1, 3, 5, 8, 10 | Tabela de recordes |
| Recorde batido | Sessão em que o 1RM estimado ou a melhor carga de alguma faixa supera todo o histórico anterior | Destaque no resumo e marcador no gráfico |
| Frequência | Sessões por semana | Número + calendário do mês |

Peso corporal: volume usa só as repetições (série × reps) e é exibido separado, sem misturar com kg.

### Métricas corporais e de dieta

| Métrica | Definição | Exibição |
|---|---|---|
| Peso | Registros de peso do app e importados do Health Connect; se houver mais de um no dia, usa o primeiro | Pontos diários; ponto importado com marcador diferente |
| Tendência do peso | Média móvel dos últimos 7 dias com registro, exibida a partir de 3 registros | Linha sobre os pontos |
| Variação do peso | Tendência atual − tendência de 7 e 28 dias atrás | Texto: "−0,4 kg em 7 dias" |
| Medidas | Último valor de cada tipo e variação desde o primeiro registro do período | Card com lista; gráfico por medida |
| Hábitos | Regras e exibição em [13](13-habitos.md); a aba Progresso só agrega a taxa de cumprimento por hábito no período | Lista com percentual e link para o detalhe |
| Aderência à dieta | Definida em [07](07-nutricao-e-macros.md) | Percentual do período, barras semanais e calendário com três estados: dentro, fora, sem registro (com texto, não só cor) |

### Gráficos

1. Biblioteca: fl_chart ([12](12-bibliotecas-e-bases-de-dados.md)).
2. Períodos: 4 semanas, 3 meses, 1 ano, tudo.
3. Cada gráfico tem título, unidade no eixo, resumo em texto e botão "Ver dados" com tabela.
4. Cores com contraste mínimo 3:1 contra o fundo nos dois temas; séries diferenciadas também por forma de marcador.
5. Sem animação quando "Remover animações" estiver ativo no Android ([03](03-ux-ui.md)).

## Fora de escopo

- Planos de treino prontos e progressão automática (fica em "Depois", [06](06-funcionalidades.md)).
- Cardio detalhado (pace, frequência cardíaca, GPS).
- Comparação com outros usuários ou com tabelas de força por idade e peso.
- Análise de composição corporal por fórmulas (dobras cutâneas).

## Em aberto

- Escolha da fórmula de 1RM (Epley é suposição; Brzycki é alternativa comum). Ambas são estimativas e divergem em repetições altas.
- Regra para mais de um peso no mesmo dia (primeiro do dia é suposição).
- Semana começando na segunda-feira é suposição.
- Verificar a origem das imagens do free-exercise-db (para saber o que mostram e se são consistentes; licença não bloqueia, uso é individual).

## Fontes

- free-exercise-db (Unlicense, estrutura do JSON, "800+ exercises"): https://github.com/yuhonas/free-exercise-db
- Liftosaur (recordes, mapa muscular, gráficos de progresso): https://github.com/astashov/liftosaur
- Fórmula de Epley: conhecimento geral de treinamento de força; fonte primária não consultada (não verificado).
