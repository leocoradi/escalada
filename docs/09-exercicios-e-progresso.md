# 09 · Exercícios e progresso

## Objetivo

Definir o catálogo de exercícios, o registro de séries, cargas e repetições, as métricas de progresso (treino e corpo) e como cada uma é exibida. A definição de aderência à dieta é de [07](07-nutricao-e-macros.md); aqui fica só a exibição.

## Decisões

| Decisão | Motivo |
|---|---|
| Catálogo inicial do free-exercise-db | Unlicense (domínio público), JSON com músculos, equipamento e imagens, mais de 800 exercícios segundo o README. Ver [12](12-bibliotecas-e-bases-de-dados.md). |
| Nome em português nos 246 exercícios mais comuns ([`dados/exercicios_pt.json`](../dados/exercicios_pt.json), com sinônimos de academia); o resto fica em inglês até o usuário renomear | Revisão de UX de 05/12/2026: com o catálogo só em inglês, "supino" não achava nada. Traduzir os 876 não vale o esforço; os comuns cobrem um treino de academia. Busca procura no nome em português, nos sinônimos e no inglês. |
| Imagens do catálogo ficam fora do APK por enquanto | São 1.746 arquivos; o nome e os músculos bastam para achar o exercício. Licença não bloqueia; o README não informa a origem das imagens ([12](12-bibliotecas-e-bases-de-dados.md)). |
| Carga sempre em kg, com 0,5 kg de precisão mínima | Uma unidade; anilhas pequenas cabem. |
| Métricas calculadas só com séries do tipo "trabalho" e marcadas como concluídas | Aquecimento distorce volume e recordes. |
| Todo gráfico tem tabela equivalente | Acessibilidade ([03](03-ux-ui.md)). |

## Requisitos

### Catálogo

1. Importação do `exercises.json` do free-exercise-db para `exercicio` ([04](04-armazenamento-de-dados.md)), com `origem_id` igual ao `id` original.
2. Mapeamento dos músculos e equipamentos para português feito em uma tabela fixa em [`dados/scripts/importar_exercicios.py`](../dados/scripts/importar_exercicios.py), que gera `dados/exercicios.json` (lista fechada do esquema do free-exercise-db).
3. O usuário pode criar exercícios, renomear e ocultar exercícios do catálogo; ocultar não apaga histórico.
4. A busca procura no nome dado pelo usuário, no nome do catálogo (português quando há), nos sinônimos, no nome em inglês, nos músculos primários e no equipamento, sem acento nem caixa; exercícios próprios vêm primeiro, depois os que começam pela primeira palavra buscada, depois os nomes curtos.
5. Reimportar o catálogo (versão nova do JSON no APK) atualiza músculos, equipamento e instruções e mantém nome, oculto e descanso dados pelo usuário. O nome que o usuário não mudou acompanha o catálogo (assim os nomes em inglês de quem já usava o app viram português). `nome_original` guarda o nome do catálogo.
   - Atalho: um nome em português trocado em `exercicios_pt.json` depois de gravado conta como renomeado pelo usuário e não muda. Guardar o nome anterior se isso acontecer.

### Registro de séries

1. Campos da série: tipo (`aquecimento`, `trabalho`, `falha`), carga (kg), repetições, RPE opcional (1 a 10), concluída.
2. Exercício de peso corporal: carga opcional; a carga registrada é a adicional (colete, cinto).
3. Validação: repetições inteiras de 0 a 100; carga de 0 a 500 kg; acima disso pede confirmação, e acima de 1.000 kg é recusada como erro de digitação.
4. Nova série copia carga e repetições da série anterior do mesmo exercício na sessão.
5. A sessão guarda `data_local` do início; uma sessão que passa da meia-noite continua no dia em que começou.
6. Só uma sessão em andamento por vez; o Início e a aba Treino oferecem "Continuar treino".
7. Sessão a partir de modelo: cria as séries planejadas com a carga alvo do modelo ou, sem ela, com carga e repetições da última execução do exercício, ainda não concluídas.
8. Botões − e + mudam a carga em 2,5 kg (mínimo 0) e as repetições em 1; tocar na carga abre o campo para digitar.
9. Descanso: ao marcar uma série como feita, começa a contagem com o descanso do exercício (padrão 90 s, ajustável de 60 s a 5 min no menu do exercício). No fim, o aparelho vibra e toca o som de alerta do sistema.
   - Atalho: a contagem só roda com a tela da sessão aberta; não há notificação com o app em segundo plano. Evoluir para notificação agendada se o uso mostrar que o aviso se perde.
10. Na primeira sessão de um exercício não há recorde: só há recorde contra histórico anterior com carga.
11. Cardio simples (fase 2): exercício do tipo `cardio` registra duração (digitada em minutos, aceita decimal) e distância (em km) no lugar de carga e repetições; 0 apaga o campo. Limites: até 24 h e 1.000 km por série. A série nova copia duração e distância da anterior, como na força. Cardio não entra em volume, 1RM, recordes nem séries por músculo; o resumo do fim do treino e o histórico mostram o total ("30 min · 4,2 km"), e a sessão conta na frequência. Pace, frequência cardíaca e GPS continuam fora ([fora de escopo](#fora-de-escopo)).
12. Esportes e atividades por tempo (pedido do usuário, 05/12/2026): exercício do tipo `atividade` (judô, natação, tênis, "1 h de academia") usa a mesma série de duração e distância do cardio. Há dois caminhos:
    - Treino > "Registrar esporte ou atividade": escolhe a atividade e informa duração ("1h", "1h30", "45 min"; número sozinho é hora, como nos hábitos), distância opcional e início (padrão: uma hora antes de agora). Grava uma sessão já finalizada com uma série concluída; não abre treino em andamento. Recusa duração zero, acima de 24 h e atividade que termina no futuro (folga de 1 minuto).
    - Dentro de um treino em andamento, a atividade entra como qualquer exercício e mostra a linha de duração e distância.
    - Lista: 20 atividades do app no catálogo (`atividade:<chave>`, em `atividadesPadrao` de `lib/dominio/treino.dart`), em ordem alfabética. O usuário cria atividades próprias pelo botão do topo da lista e renomeia ou oculta qualquer uma; reimportar a lista mantém nome e oculto, como no free-exercise-db.
    - Histórico: sessão só por tempo mostra a duração (e a distância) sem a contagem de séries. Toda sessão do histórico pode ser excluída, com "Desfazer"; a exclusão vale também no Health Connect.
    - Fica fora: calorias por MET. A meta de kcal já conta a atividade física pelo nível de atividade do perfil ([07](07-nutricao-e-macros.md)), e somar o gasto do exercício contaria duas vezes; mandar calorias ao Health Connect exigiria outra permissão (`WRITE_TOTAL_CALORIES_BURNED`).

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
2. Períodos: 28 dias (rótulo curto para caber em 360 dp), 3 meses, 1 ano, tudo.
3. Cada gráfico tem título, unidade no eixo, resumo em texto e botão "Ver dados" com tabela.
4. Cores com contraste mínimo 3:1 contra o fundo nos dois temas; séries diferenciadas também por forma de marcador.
5. Sem animação quando "Remover animações" estiver ativo no Android ([03](03-ux-ui.md)).

## Como está no app (fase 1, passo 6, parte 1)

A aba Progresso abre com os gráficos e, abaixo deles, Health Connect e histórico de peso. O backup saiu daqui para Ajustes na revisão de UX de 05/12/2026 (M8). Código: regras em `lib/dominio/progresso.dart` (testes em `test/progresso_dominio_test.dart`), leituras em `lib/dados/progresso.dart`, tela em `lib/telas/progresso_graficos.dart`.

- **Período**: um seletor no topo vale para todos os cartões. "Tudo" começa no primeiro dado de cada cartão.
- **Peso**: pontos diários (círculo = app, quadrado = Health Connect) e a linha da tendência. Tendência e variação são calculadas com o histórico inteiro; o período só recorta o que aparece. A variação de N dias compara a tendência atual com a do último ponto até N dias atrás.
- **Aderência à dieta**: percentual e dias com registro no período, sem o dia de hoje ([07](07-nutricao-e-macros.md), regra 3); barras com a fração de dias dentro da meta por semana; calendário das **últimas 4 semanas** com ícone por estado (dentro, fora, sem registro) e rótulo para leitor de tela. Dias antes da primeira meta não entram.
- **Treino**: frequência em barras de sessões por semana (semanas sem treino aparecem com zero); séries por músculo no período com a média por semana; um seletor de exercício (o mais feito no período vem primeiro) para o 1RM por sessão e o volume semanal daquele exercício. Exercício sem carga mostra repetições por semana no lugar do volume em kg.
- **Hábitos**: taxa de cumprimento de cada hábito ativo no período, com toque para o detalhe. No detalhe de hábito de quantidade ou duração, barras por dia do mês com a linha tracejada da meta (duração em horas).
- **Acessibilidade**: o gráfico fica oculto para o leitor de tela, que lê o resumo em texto; "Ver dados" abre a tabela (mais recente primeiro). A duração da animação vai a zero com "Remover animações". Tendência em louro/bronze e pontos na cor do texto, os dois acima de 3:1 contra o fundo nos dois temas.

- **Medidas (parte 2)**: cartão "Medidas" com o último valor de cada tipo no período e a variação desde o primeiro registro do período (`resumoMedida`); toque abre a tela da medida, com gráfico, tabela e a lista para editar. "Registrar medida" pergunta o tipo: peso, % de gordura, cintura, quadril, peito, braços e coxas (direito e esquerdo). Faixas aceitas em `tiposMedida` (`lib/dados/medidas.dart`); as de circunferência são suposição larga, só para barrar erro de digitação. O tipo "outra" do esquema fica sem tela, porque a tabela não guarda o nome.

Diferenças do requisito, a revisar com o uso:

- Frequência mostra barras semanais no lugar do "calendário do mês"; o hábito automático "Treino" já tem esse calendário ([13](13-habitos.md)).
- "Séries por grupo muscular na semana" aparece como total do período e média semanal.
- Melhor carga por faixa e marcador de recorde no gráfico ficam no resumo da sessão; ainda não estão no gráfico de 1RM.

## Fora de escopo

- Planos de treino prontos e progressão automática (fica em "Depois", [06](06-funcionalidades.md)).
- Cardio detalhado (pace, frequência cardíaca, GPS).
- Comparação com outros usuários ou com tabelas de força por idade e peso.
- Análise de composição corporal por fórmulas (dobras cutâneas).

## Em aberto

- Escolha da fórmula de 1RM (Epley é suposição; Brzycki é alternativa comum). Ambas são estimativas e divergem em repetições altas.
- Regra para mais de um peso no mesmo dia (primeiro do dia é suposição).
- Semana começando na segunda-feira é suposição.
- Verificar a origem das imagens do free-exercise-db e decidir se entram no APK (aumentam o tamanho) ou se ficam de fora de vez.

## Fontes

- free-exercise-db (Unlicense, estrutura do JSON, "800+ exercises"): https://github.com/yuhonas/free-exercise-db
- Liftosaur (recordes, mapa muscular, gráficos de progresso): https://github.com/astashov/liftosaur
- Fórmula de Epley: conhecimento geral de treinamento de força; fonte primária não consultada (não verificado).
