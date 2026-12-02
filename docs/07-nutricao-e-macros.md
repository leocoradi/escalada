# 07 · Nutrição e macros

## Objetivo

Ser o único dono das regras de cálculo de calorias e macronutrientes, das metas, da origem dos valores nutricionais, das unidades e porções, da definição de aderência à dieta e dos casos de borda. Outros arquivos apenas referenciam estas regras.

## Decisões

| Decisão | Motivo |
|---|---|
| Valores nutricionais vêm sempre de uma fonte identificada (TACO, IBGE/POF, Open Food Facts, rótulo digitado, USDA ou o próprio usuário), por 100 g ou 100 ml | Rastreabilidade; nenhum valor é inventado pelo app. |
| A energia de um alimento usa o kcal informado pela fonte; o cálculo 4/4/9 só entra quando a fonte não traz kcal | As fontes calculam energia com fatores próprios; recalcular criaria divergência com a tabela. |
| Carboidrato é o valor "carboidrato" da fonte, sem subtrair fibra | Evita misturar métodos. Nota: na USDA o campo é "Carbohydrate, by difference"; na TACO, o carboidrato é "obtido por diferença" (metadados da conversão IgorFZ/taco-br, extraídos do PDF de 2011). |
| Cálculos em precisão total; arredondamento só na exibição | Somar valores arredondados acumula erro. |
| O dia de um registro é a `data_local` no momento do registro e não muda depois | Viagens e mudança de fuso não movem refeições entre dias. |
| O app calcula uma meta sugerida a partir de peso, altura, idade, sexo, atividade, objetivo e, se houver, % de gordura; o usuário edita qualquer número antes de salvar | Pedido do usuário (02/12/2026): pedir os dados do corpo e usar fórmulas com base científica. A sugestão é estimativa populacional, não prescrição; a meta digitada à mão continua valendo. |

## Requisitos

### Origem e importação dos valores

1. Cada alimento guarda `origem`, `origem_id` e, para catálogos, `versao_catalogo` ([04](04-armazenamento-de-dados.md)).
2. Na importação da TACO, cada valor é copiado da tabela original. Símbolos da TACO (segundo os metadados da conversão IgorFZ/taco-br, extraídos do PDF de 2011):
   - "Tr" (traço: valor abaixo do arredondamento ou do limite de quantificação): 0;
   - "NA" (não aplicável) em kcal, proteína, carboidrato, gordura ou fibra: 0, porque o componente não existe no alimento (proteína do óleo, kcal do sal); em outros nutrientes: `null`;
   - célula em branco (análise não solicitada): `null`;
   - "*" (análise em reavaliação): `null`, com o motivo guardado para exibir "dado em reavaliação".
3. Leite de vaca integral e desnatado UHT, coco verde e um iogurte estão "em reavaliação" na TACO (sem valores). Até o usuário cadastrar o leite que compra (código de barras ou rótulo), pratos com leite usam o leite em pó integral da TACO reconstituído com água.
4. A importação é validada por amostragem: 20 alimentos escolhidos ao acaso, conferidos contra o PDF oficial. O resultado da conferência fica registrado no repositório.
5. Produtos de bases colaborativas (Open Food Facts) são marcados como "não conferido" até o usuário confirmar.
6. Produto lido por código de barras com valores só "por porção" no Open Food Facts ou no rótulo digitado: converte para 100 g com `valor_100 = valor_porcao ÷ gramas_porcao × 100`, e a porção do rótulo vira uma porção cadastrada. Sem o peso da porção, o produto fica incompleto até o usuário informar.
7. Os 32 alimentos do grupo "Alimentos preparados" da TACO e os pratos da tabela do IBGE/POF são importados com os valores por 100 g da publicação, com a mesma conferência por amostragem da TACO.

### Unidades e porções

1. Unidades aceitas: `g`, `ml` e `porcao`.
2. A quantidade é convertida para a unidade base do alimento:
   - alimento com base 100 g: aceita `g` ou porção (que tem peso em g);
   - alimento com base 100 ml: aceita `ml` ou porção (com volume em ml, guardado no campo `gramas` como ml);
   - `ml` em alimento de base 100 g (ou o contrário) é bloqueado no MVP, porque exige densidade. O usuário cria uma porção ("1 copo = 240 g", por exemplo) com o peso que ele mediu.
3. Fórmula por nutriente `n` de um registro:

   `valor_n = snapshot_n_por_100 × quantidade_base / 100`

   onde `quantidade_base` é a quantidade em g ou ml.
4. Totais do dia: soma de `valor_n` de todos os registros não excluídos cuja refeição tem a `data_local` do dia.

### Energia

1. Se a fonte traz kcal: usar.
2. Se não traz kcal e traz os três macros: `kcal = 4 × proteína + 4 × carboidrato + 9 × gordura` (fatores gerais de Atwater). O registro fica com `energia_estimada = true` e a tela mostra "kcal estimada".
3. Se faltar kcal e algum macro: o nutriente ausente conta 0 no total, e o dia é marcado como "incompleto" com a lista dos alimentos sem dado.
4. Álcool, fibra e polióis não são calculados à parte no MVP; a kcal da fonte já os considera quando a fonte os incluiu.

### Metas

1. Meta = kcal, proteína (g), carboidrato (g), gordura (g) e tolerância (%; padrão 10%), com `vigente_desde`.
2. A meta de um dia é a de maior `vigente_desde` que seja menor ou igual à `data_local` do dia. Mudar a meta não altera dias anteriores.
3. Verificação de consistência ao salvar: se `|kcal − (4P + 4C + 9G)| / kcal > 5%`, mostrar aviso (sem bloquear).
4. Meta com kcal ≤ 0 ou macro negativo é recusada.

### Cálculo da meta

Código em [`lib/dominio/calculo_meta.dart`](../lib/dominio/calculo_meta.dart), testes em [`test/calculo_meta_test.dart`](../test/calculo_meta_test.dart). Dados pedidos em Ajustes > Meta diária > "Calcular pelos meus dados": sexo biológico, data de nascimento, altura (cm), peso (kg; vem do último peso registrado, e um valor novo vira registro de peso), % de gordura (opcional), atividade e objetivo. O perfil fica em `app_meta` (chave `perfil`) e entra no backup.

| Etapa | Regra | Fonte |
|---|---|---|
| Idade | Anos completos na data do cálculo. Menor de 18 anos é recusado; acima de 78 sem % de gordura, aviso. | Faixa da amostra de Mifflin (19 a 78 anos) |
| Gasto basal sem % de gordura | Mifflin-St Jeor: `10 × peso + 6,25 × altura − 5 × idade + 5` (homem) ou `− 161` (mulher) | Mifflin et al. 1990 (498 adultos saudáveis). A revisão sistemática de Frankenfield et al. 2005 concluiu que essa equação "é mais provável que as outras testadas" de acertar dentro de 10% do medido, em obesos e não obesos |
| Gasto basal com % de gordura | Cunningham: `500 + 22 × massa magra`, com `massa magra = peso × (1 − %gordura/100)` | Cunningham 1980, como reproduzido na tabela 1 de Top Clin Nutr 2013;28(2):120-135 |
| Gasto do dia | `basal × fator de atividade`. Sedentária ou leve 1,55; ativa 1,85; vigorosa 2,20 (meio de cada faixa) | FAO/WHO/UNU 2004, tabela 5.3: PAL 1,40-1,69, 1,70-1,99 e 2,00-2,40; valores acima de 2,40 são difíceis de manter |
| Perder gordura | `− ritmo × peso × 7.700 / 7` kcal por dia, com ritmo de 0,5, 0,75 ou 1% do peso por semana (padrão 0,5%) | Ritmo: Helms et al. 2014 (0,5 a 1% por semana para preservar músculo). 7.700 kcal/kg é a regra de 3.500 kcal por libra; Hall 2008 mostra que ela serve para quem tem mais gordura e superestima o déficit necessário para quem tem pouca |
| Manter | Sem ajuste | — |
| Ganhar massa | `+ 10%` do gasto do dia | Iraki et al. 2019: superávit de cerca de 10 a 20% e ganho de 0,25 a 0,5% do peso por semana para iniciantes e intermediários; avançados, mais conservador. O app usa o piso |
| kcal | Arredondada para a dezena | — |
| Proteína | Manter ou ganhar: 1,6 g/kg. Perder: 2,0 g/kg; com % de gordura, 2,3 g/kg de massa magra | Morton et al. 2018: acima de 1,62 g/kg/dia (IC 95% 1,03 a 2,20) não houve ganho adicional de massa magra com treino de força. ISSN 2017 (Jäger et al.): 1,4 a 2,0 g/kg/dia para quem se exercita e 2,3 a 3,1 g/kg/dia em déficit para treinados. Helms et al. 2014: 2,3 a 3,1 g/kg de massa magra |
| Gordura | 25% da kcal | Dentro da AMDR do Institute of Medicine (20 a 35% da energia para adultos) e da faixa de Helms et al. 2014 (15 a 30%) |
| Carboidrato | O restante: `(kcal − 4 × proteína − 9 × gordura) / 4`; se der negativo, 0 com aviso | Fatores 4/4/9 da seção Energia |
| Avisos | Meta abaixo do gasto basal; IMC ≥ 30 sem % de gordura (a proteína por kg de peso total fica alta) | Inferência do app |

A tela mostra basal, gasto do dia e ajuste, e lembra que o número é estimativa: conferir o peso por 2 a 3 semanas e ajustar a meta (suposição do app sobre o prazo; não verificado em fonte).

### Aderência à dieta

1. **Dia registrado**: tem pelo menos um registro de alimento não excluído (inclui registro rápido).
2. **Dia dentro da meta**: dia registrado e `|kcal_consumida − kcal_meta| ≤ kcal_meta × tolerância`.
3. **Aderência no período** = dias dentro da meta ÷ dias corridos do período (dias sem registro ficam no denominador). O período nunca inclui o dia de hoje, que ainda está aberto.
4. A exibição também mostra "dias registrados ÷ dias do período", para separar falta de registro de dia fora da meta.
5. Dias marcados como incompletos contam normalmente, com aviso no gráfico.

Exibição em [09](09-exercicios-e-progresso.md).

### Receitas (MVP, base da aba de receitas de [08](08-sugestoes-e-preferencias.md))

1. Total da receita: `total_n = Σ valor_n` dos ingredientes, cada um calculado pela fórmula de registro acima.
2. Por porção: `por_porcao_n = total_n ÷ porcoes` (`porcoes` > 0, obrigatório).
3. Por 100 g (para registrar em gramas): `por_100_n = total_n ÷ peso_final_g × 100`. Sem peso final informado, usa-se a soma dos pesos dos ingredientes, com aviso de que a perda ou ganho de água no cozimento não foi considerado.
4. Registrar receita no diário grava um registro com a receita como alimento (`origem = 'receita'`) e o snapshot por 100 g ou por porção do momento; editar a receita depois não muda registros antigos.
5. Ingrediente sem kcal marca a receita como incompleta; regras de energia acima valem para cada ingrediente.
6. Ingrediente em medida caseira (xícara, colher, copo, unidade, lata) é convertido para gramas pela tabela [`dados/medidas_caseiras.csv`](../dados/medidas_caseiras.csv): volume da medida × densidade do ingrediente, ou peso por unidade. Um peso declarado na própria linha ("(50 g)") vale mais que a tabela. Receita convertida assim fica com `estimado = true`. "A gosto" e "pitada" contam 0 g.

### Arredondamento e exibição

| Valor | Exibição |
|---|---|
| kcal | inteiro, arredondamento meio para cima (0,5 → 1) |
| Macros (g) | inteiro; entre 0 e 0,5 g aparece "< 1 g"; zero exato aparece "0 g" |
| Percentual da meta | inteiro, sem limite em 100% |
| Quantidade digitada | até 1 casa decimal |

Os totais exibidos podem diferir em ±1 da soma dos itens exibidos, porque a soma é feita antes do arredondamento. Isso é esperado e documentado na tela de ajuda.

### Casos de borda

| Caso | Regra |
|---|---|
| Alimento sem kcal e sem macros | Registro permitido; conta 0; dia marcado "incompleto" |
| Quantidade zero ou negativa | Recusada no formulário ("informe uma quantidade maior que zero") |
| Quantidade acima de 5.000 g ou ml | Pede confirmação (provável erro de digitação) |
| Vírgula decimal | Aceita "150,5" e "150.5"; armazena número |
| Porção excluída depois de usada | Registros antigos mantêm `gramas`; o cálculo não depende da porção |
| Alimento do catálogo corrigido em nova versão | Registros antigos mantêm o snapshot; só registros novos usam o novo valor |
| Refeição feita às 23h50 e registrada às 00h10 | O usuário pode trocar a data na folha de registro; por padrão vale a data do momento do registro |
| Viagem para outro fuso | `data_local` e `fuso` gravados no registro não mudam; o dia "hoje" segue o fuso atual do aparelho |
| Horário de verão ou mudança de fuso no meio do dia | A data local de cada registro é a que valia no instante do registro; não há recálculo |
| Nenhuma meta definida | Início e Diário mostram só os totais e pedem a meta; aderência não é calculada; aba Receitas fica bloqueada ([08](08-sugestoes-e-preferencias.md)) |
| Meta alterada no meio do dia | Vale a nova meta para o dia inteiro, se `vigente_desde` for hoje |

## Fora de escopo

- Ajuste automático da meta pela variação real de peso (fase 2 ou Depois).
- Fórmulas para menores de 18 anos, gestantes e lactantes.
- Ajuste da meta por exercício realizado.
- Micronutrientes no cálculo de aderência.
- Índice glicêmico, carga glicêmica, densidade de líquidos.

## Em aberto

- Tolerância padrão de 10% é suposição.
- Se proteína mínima deve entrar na definição de "dia dentro da meta" (hoje, só kcal).
- Proteína para IMC ≥ 30 sem % de gordura: hoje só avisa. Usar peso de referência exige uma fonte que ainda não foi lida.
- Os fatores de atividade multiplicam o gasto em repouso das equações, e a FAO define o PAL sobre o metabolismo basal; a diferença entre os dois é ignorada (suposição).

## Fontes

- USDA FDC API Guide (nomenclatura de nutrientes e licença): https://fdc.nal.usda.gov/api-guide
- TACO, 4ª edição revisada e ampliada (NEPA/UNICAMP, 2011), PDF indicado pelo usuário (gov.br/agricultura): https://www.gov.br/agricultura/pt-br/assuntos/inspecao/produtos-vegetal/legislacao-programas-nacionais-e-seguranca-dos-alimentos-1/legislacao/legislacao-vinhos-e-bebidas/tabela-brasileira-de-composicao-de-alimentos_taco_2011.pdf (não abriu desta sessão)
- TACO em JSON, com metadados de símbolos e método do carboidrato: https://github.com/IgorFZ/taco-br
- TACO, 4ª edição, PDF disponibilizado pelo CFN: https://www.cfn.org.br/index.php/biblioteca/tabela-brasileira-de-composicao-de-alimentos-4a-edicao/
- Mifflin MD, St Jeor ST et al. A new predictive equation for resting energy expenditure in healthy individuals. Am J Clin Nutr, fev. 1990: https://pubmed.ncbi.nlm.nih.gov/2305711/
- Frankenfield D, Roth-Yousey L, Compher C. Comparison of predictive equations for resting metabolic rate in healthy nonobese and obese adults: a systematic review. J Am Diet Assoc. 2005;105(5):775-789: https://pure.psu.edu/en/publications/comparison-of-predictive-equations-for-resting-metabolic-rate-in-/
- Cunningham JJ. A reanalysis of the factors influencing basal metabolic rate in normal adults. Am J Clin Nutr, 1980: https://pubmed.ncbi.nlm.nih.gov/7435418/ (resumo não aberto; equação conferida na tabela 1 de https://pmc.ncbi.nlm.nih.gov/articles/PMC3779143/table/T1)
- FAO/WHO/UNU. Human energy requirements, 2004, cap. 5, tabela 5.3: https://www.fao.org/4/Y5686e/y5686e07.htm
- Helms ER, Aragon AA, Fitschen PJ. Evidence-based recommendations for natural bodybuilding contest preparation: nutrition and supplementation. J Int Soc Sports Nutr. 2014;11:20: https://pmc.ncbi.nlm.nih.gov/articles/PMC4033492/
- Jäger R et al. International Society of Sports Nutrition Position Stand: protein and exercise. J Int Soc Sports Nutr. 2017;14:20: https://pmc.ncbi.nlm.nih.gov/articles/PMC5477153/
- Morton RW et al. A systematic review, meta-analysis and meta-regression of the effect of protein supplementation on resistance training-induced gains in muscle mass and strength in healthy adults. Br J Sports Med. 2018;52(6):376-384: https://pmc.ncbi.nlm.nih.gov/articles/PMC5867436/
- Nutrition Recommendations for Bodybuilders in the Off-Season: A Narrative Review. Sports (Basel). 2019;7(7):154: https://pubmed.ncbi.nlm.nih.gov/31247944/
- Hall KD. What is the required energy deficit per unit weight loss? Int J Obes. 2008;32(3):573-576: https://pubmed.ncbi.nlm.nih.gov/17848938/
- Institute of Medicine, AMDR e RDA de proteína de 0,8 g/kg (comunicado de 05/09/2002; o relatório completo não abriu desta sessão): https://www.nationalacademies.org/news/2002/09/report-offers-new-eating-and-physical-activity-targets-to-reduce-chronic-disease-risk
- Fatores de Atwater 4/4/9: conhecimento geral de nutrição; fonte primária não consultada nesta sessão (não verificado).
