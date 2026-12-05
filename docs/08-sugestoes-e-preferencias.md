# 08 · Sugestões, receitas e preferências

## Objetivo

Ser o dono das regras de preferências alimentares (gostos, exclusões e alergias), da tela de sugestão de receitas por tipo de refeição no estilo "deslizar para aceitar ou recusar", e das sugestões de alimentos para fechar o dia. O cálculo de calorias e macros, inclusive de receitas, é o de [07](07-nutricao-e-macros.md); o esquema, o de [04](04-armazenamento-de-dados.md); o desenho das telas, o de [03](03-ux-ui.md).

Pedido do usuário (02/12/2026): uma aba de sugestão de receitas por tipo de refeição, funcionando como um "tinder", baseada na meta diária de calorias e macros, e a possibilidade de excluir alimentos e ingredientes de que não gosta ou aos quais tem alergia.

## Decisões

| Decisão | Motivo |
|---|---|
| Sugestões por regras determinísticas, sem modelo de IA | Explicáveis, testáveis, offline e sem enviar dados a terceiros. |
| A tela de receitas exige meta diária de kcal e macros | A porção sugerida e a ordem das receitas dependem do que falta para a meta (pedido do usuário). |
| Três tipos de preferência: **gosto**, **excluir** e **alergia** | Simples de entender. "Excluir" cobre não gostar e restrição; "alergia" é bloqueio rígido com aviso extra. |
| Exclusão e alergia são filtros rígidos, aplicados antes de qualquer pontuação, sobre cada ingrediente da receita | Uma receita com um ingrediente excluído nunca aparece. |
| Cada carta de receita mostra o motivo da sugestão e a porção calculada | O usuário entende e corrige as preferências. |
| Cartas de receita vêm de três fontes: **pratos brasileiros com macros** (preparações da tabela do IBGE/POF 2008-2009 e da TACO), **receitas do usuário** e, como **inspiração**, o modo de preparo do afrodite.json ligado ao prato pelo nome | Pedido do usuário (02/12/2026): sem revisão manual receita por receita, com receitas do dia a dia do brasileiro que já tenham macros. Os macros vêm sempre da tabela (prato) ou do cálculo por ingrediente (receita do usuário), nunca do afrodite.json, que não tem macros. TheMealDB fica para a fase 2 ([12](12-bibliotecas-e-bases-de-dados.md)). |
| Gestos sempre com botões equivalentes | Acessibilidade ([03](03-ux-ui.md)). |

## Requisitos

### Preferências

1. **Gosto**: alimento, ingrediente, grupo da TACO ou termo; aumenta a pontuação de receitas e alimentos que o contêm.
2. **Excluir**: alimento, ingrediente, grupo ou termo que o usuário não quer ver (não gosta, restrição alimentar). Nada que case com a exclusão aparece em sugestões, receitas ou buscas de sugestão. Na busca manual do diário, o item aparece com a marca "excluído", para o usuário poder registrar se comeu mesmo assim.
3. **Alergia**: igual a "excluir", e também:
   - ao registrar manualmente um alimento ou receita que case com a alergia, o app mostra um alerta antes de salvar;
   - na primeira alergia cadastrada, o app mostra o aviso: "O filtro usa o nome, o grupo e os ingredientes cadastrados. Confira sempre o rótulo." A TACO não lista alérgenos; produtos do Open Food Facts (fase 2) podem ter alérgenos preenchidos pela comunidade.
4. Comparação de termos sem acento e sem diferença de maiúsculas, contra nome do alimento, grupo e nome de cada ingrediente da receita.
   Pratos do app têm ingredientes da TACO e alérgenos marcados por palavra-chave (ver [`dados/README.md`](../dados/README.md)); pratos da tabela do IBGE/POF não têm lista de ingredientes: o filtro usa o nome e o grupo do prato e, quando houver receita de inspiração ligada, também o texto dos ingredientes dela (filtro conservador: na dúvida, o prato sai). Para alergias, o aviso do item 3 vale em dobro, porque o prato da tabela é uma média e não a receita de quem cozinhou.
5. Tela de preferências em Ajustes e atalho a partir de qualquer alimento ou ingrediente ("Excluir este ingrediente", "Tenho alergia"). "Tenho alergia" num alimento cadastrado grava um termo com o nome até a primeira vírgula ("Amendoim, grão, cru" vira "Amendoim"), para pegar também as outras formas do alimento, os ingredientes sem vínculo e os alérgenos marcados. "Gosto" e "excluir" continuam valendo só para aquele alimento.
6. Preferências implícitas: ingredientes de receitas aceitas ganham pontuação; receitas recusadas ficam fora por um tempo (regras abaixo). Implícito nunca vira exclusão nem alergia; só o usuário cria essas.

### Fontes das cartas

1. **Pratos do app** ([`dados/pratos_app.json`](../dados/pratos_app.json), 98 pratos): combinações do dia a dia (ex.: arroz, feijão, frango grelhado e salada; cuscuz com ovo; iogurte com banana e aveia) escritas para o app com ingredientes em gramas da TACO e macros calculados por script pela fórmula de [07](07-nutricao-e-macros.md). Já vêm com tipos de refeição e alérgenos por ingrediente; 31 dos 32 preparados da TACO entram como componente. São a primeira fonte de cartas: cobrem café (27), almoço (46), lanche (39), jantar (43) e ceia (18).
2. **Pratos da tabela**: preparações prontas (ex.: feijoada, baião de dois, arroz com feijão, quando presentes na tabela) importadas no build do grupo "Alimentos preparados" da TACO (32 pratos, ex.: feijoada, baião de dois, cuscuz de milho, tapioca com manteiga, estrogonofe de frango, vaca atolada) e da tabela do IBGE/POF 2008-2009, com valores por 100 g. A TACO é a fonte prioritária (termos permitem reprodução com citação); a POF completa o que faltar. Cada prato recebe tipos de refeição por uma tabela de mapeamento feita uma vez no build (por grupo e palavras do nome, ex.: "cuscuz", "tapioca", "pão" → café; "feijoada", "arroz" → almoço/jantar). O usuário pode mudar os tipos de um prato a qualquer momento.
2. **Receitas do usuário**: com ingredientes e porções ([07](07-nutricao-e-macros.md)).
3. **Inspiração do afrodite.json**: no build, cada prato é ligado automaticamente às receitas do afrodite.json com nome parecido (comparação sem acento, palavras principais). A carta e o detalhe mostram "Como fazer (inspiração)" com o modo de preparo dessa receita, com o aviso "texto de receita da internet, não revisado; os valores nutricionais são do prato da tabela". Sem revisão manual. Prato sem correspondência aparece sem modo de preparo.
4. **Receitas do afrodite com macros estimados** ([`dados/receitas_afrodite_calculadas.json`](../dados/receitas_afrodite_calculadas.json), 585 receitas: lanche 284, almoço 213, jantar 213, café 47, 81 sem tipo): receitas com ingredientes convertidos para gramas pela tabela de medidas caseiras ([`dados/README.md`](../dados/README.md)). A carta mostra o selo "valores estimados"; nas 161 receitas parciais (campo `completa = false`), o selo é "estimado, parcial" e o detalhe lista os ingredientes que ficaram fora da conta. A porção sugerida usa o peso total dos ingredientes (regra de receita sem peso final de [07](07-nutricao-e-macros.md)). Os tipos de refeição saem de palavras do nome (ex.: "bolo", "cookie" → lanche), e o usuário pode corrigir. O alérgeno vem dos ingredientes ligados à TACO e do texto das linhas.
4. Receitas do afrodite.json sem prato correspondente não viram carta (não há como calcular macros sem revisão). Ficam pesquisáveis em "Ideias", só como texto.

### Receitas por tipo de refeição (aba Alimentação → Receitas)

**Pré-condição**: meta vigente para hoje ([07](07-nutricao-e-macros.md)). Sem meta, a aba mostra só o botão "Definir meta diária".

**Entrada**: tipo de refeição (café, almoço, lanche, jantar, ceia; o padrão segue a hora atual e pode ser trocado no topo da tela).

**Alvo da refeição**:
1. `restante_n = max(meta_n − consumido_n, 0)` para kcal, P, C e G, com o consumo de hoje.
2. `alvo_n = restante_n ÷ refeições_restantes`, onde `refeições_restantes` é o número de tipos de refeição de hoje ainda sem registro, incluindo a escolhida (mínimo 1). Se a refeição escolhida já tiver registro, o alvo é o restante inteiro dividido pelas refeições restantes contando com ela.
3. Se `restante_kcal` for menor que 100 kcal, a tela avisa que a meta do dia já foi atingida e mostra receitas apenas se o usuário tocar em "Mostrar assim mesmo".

**Candidatas**:
1. Pratos e receitas do usuário marcados com o tipo de refeição escolhido.
2. Remover receitas com qualquer ingrediente que case com **excluir** ou **alergia**.
3. Remover receitas marcadas "Nunca mostrar".
4. Remover receitas recusadas ("Agora não") nos últimos 14 dias para o mesmo tipo de refeição.
5. Remover receitas com ingrediente sem kcal (dado incompleto); elas aparecem só na lista de receitas, com aviso.

**Porção sugerida**:
- Receita do usuário: `fator = alvo_kcal ÷ kcal_por_porcao`, arredondado para baixo em passos de 0,5 porção; mínimo 0,5 e máximo 3.
- Prato da tabela (valores por 100 g): `gramas = alvo_kcal ÷ kcal_por_100 × 100`, arredondado para baixo em múltiplos de 10 g; mínimo 50 g, máximo 600 g; mostra também a medida caseira, se a tabela trouxer.
- Se nem o mínimo cabe no alvo, a carta vai para o fim da fila, marcada "acima do alvo".
- A carta mostra kcal e macros para essa porção e o percentual do alvo de cada um.

**Pontuação** (ordem das cartas):
- `aderencia = 1 − média(|valor_n − alvo_n| ÷ alvo_n)` para P, C e G, limitada entre 0 e 1 (macros com alvo 0 ficam fora da média).
- `+ 0,1` por ingrediente marcado como **gosto** (limite 0,3).
- `+ 0,05` por vez que a receita foi aceita nos últimos 60 dias (limite 0,25).
- `− 0,2` se a receita foi aceita nos últimos 3 dias (variedade).
- Empate: receita mostrada há mais tempo primeiro.

**Ações na carta** (gesto e botão equivalentes):

| Ação | Gesto | Efeito |
|---|---|---|
| Quero | Deslizar para a direita | Vai para "Escolhidas de hoje"; soma 1 aceite; ingredientes ganham preferência implícita |
| Agora não | Deslizar para a esquerda | Some por 14 dias para esse tipo de refeição |
| Nunca mostrar | Botão no menu da carta | Remove a receita das sugestões até o usuário reverter em Ajustes |
| Excluir ingrediente | Botão no detalhe da carta | Cria preferência **excluir** para o ingrediente escolhido e reaplica os filtros |
| Registrar | Botão em "Escolhidas" | Lança o prato ou a receita na refeição com a porção sugerida (editável) |
| Desfazer | Botão após cada ação | Reverte a última ação |

Quando acabam as candidatas, a tela informa quantas receitas foram filtradas por exclusão, alergia e recusa, com atalho para cadastrar receita nova.

### Sugestões de alimentos para fechar o dia (Visão geral)

1. Só com meta e com mais de 100 kcal restantes.
2. Macro prioritário: o de maior `restante_n ÷ meta_n` entre P, C e G.
3. Candidatos: favoritos, alimentos com **gosto** e alimentos registrados nos últimos 30 dias; se forem menos de 10, completar com alimentos dos grupos marcados como **gosto**.
4. Filtro rígido de **excluir** e **alergia**; remover alimentos sem kcal ou sem o macro prioritário.
5. Quantidade: a menor entre a que fecha o macro prioritário, a que não passa da kcal restante e o teto de uma sugestão (200 g e 500 kcal; suposição do app, sem fonte), arredondada para baixo em 10 g; abaixo de 20 g, ou trazendo menos de 10% do macro que falta, descartar. Se o alimento tem medida caseira que dê de 1 a 6 (em meios) sem passar dessa quantidade, a sugestão sai nela, com as gramas entre parênteses ("2 potes (200 g)"); entre as medidas, a que chega mais perto. O motivo, em linguagem comum: "Completa a proteína que falta" quando a quantidade traz ao menos 95% do macro, senão "Ajuda na proteína que falta"; depois "seu favorito", "você gosta" e "você comeu em N dias dos últimos 30".
6. Pontuação: densidade do macro prioritário por kcal, normalizada de 0 a 1, mais 0,1 por **gosto**, mais 0,05 por dia com registro nos últimos 30 dias (limite 0,5).
7. Até 5 sugestões, cada uma com quantidade, kcal, macros e motivo.

### Testes mínimos

- Receita com um único ingrediente sob **alergia** nunca aparece, mesmo sendo a mais aceita.
- Sem meta, a aba Receitas não mostra cartas.
- A porção sugerida nunca passa o alvo de kcal da refeição (exceto receitas marcadas "acima do alvo").
- "Agora não" some por 14 dias e volta no 15º.
- Registrar a receita escolhida atualiza o total do dia com a regra de [07](07-nutricao-e-macros.md).

## Como está no app (fase 1, passo 3)

O que foi construído e onde difere do texto acima. Código em [`lib/dominio/receitas.dart`](../lib/dominio/receitas.dart) (regras, sem banco) e [`lib/dados/receitas.dart`](../lib/dados/receitas.dart); testes em `test/receitas_dominio_test.dart` e `test/receitas_test.dart`, que cobrem os cinco testes mínimos.

- **Fontes das cartas**: os 98 pratos do app e as 585 receitas do afrodite com macros estimados, importados do APK no primeiro uso (`prato:...` e `afrodite:...`), mais as receitas do usuário. Os pratos da tabela (preparados da TACO e IBGE/POF, fonte 2) ainda não viram cartas.
- **Modo de preparo**: as receitas do afrodite trazem o próprio modo de preparo (546 das 585), copiado do afrodite.json por [`dados/scripts/adicionar_preparo.py`](../dados/scripts/adicionar_preparo.py), com o aviso de texto não revisado. A ligação automática prato ↔ receita pelo nome e a aba "Ideias" ficaram para depois: nos dados atuais nenhum prato do app tem `inspiracao_id`.
- **Porção**: prato do app e receita do usuário em porções (0,5 a 3); receita do afrodite em gramas (50 a 600 g), pelo peso dos ingredientes.
- **Registrar**: a receita vira um alimento `receita:<id>` com valores por 100 g e a porção dela, e entra no diário pela mesma regra de qualquer alimento; o registro pode ser editado no Diário. O total do dia bate com a carta (teste).
- **Termo** casa por trecho do texto sem acento ("ovo" pega "ovos"); na dúvida o item sai. A receita é comparada pelo nome, por cada ingrediente (linha da receita, nome e grupo do alimento ligado) e pela lista de alérgenos marcados, então alergia a "leite" tira tudo marcado com leite.
- **Preferência implícita** (suposição): cada ingrediente presente em receita aceita nos últimos 60 dias soma 0,1, dividindo o limite de 0,3 com os gostos explícitos.
- **Empate** na pontuação: a receita com a ação mais antiga (ou nenhuma) primeiro; o app não guarda quando uma carta foi só mostrada.
- **Escolhidas de hoje** são por tipo de refeição; ao registrar, a receita sai da lista.
- **Onde criar preferência**: termo livre em Ajustes → Preferências; alimento na folha de quantidade (menu ao lado da estrela); ingrediente no detalhe da carta. Grupo da TACO ainda não tem tela.
- **Alerta de alergia** no registro manual, inclusive de receita registrada antes (pelos ingredientes dela). Na busca do diário, o item que casa com exclusão aparece com "excluído" e o de alergia com "ALERGIA".
- **Sugestões para fechar o dia** ficam no Início, abaixo das barras. A quantidade sai na medida caseira quando há uma que sirva (regra 5) e tocar abre a folha já nela. O teto de 200 g e 500 kcal entrou depois que a captura do Início mostrou 6,8 kg de brócolis com 1.703 kcal restantes.
- **Sem animações** no sistema: a carta não arrasta, só os botões funcionam.
- Fica para depois: mudar os tipos de refeição de um prato do catálogo (81 receitas do afrodite sem tipo nunca aparecem), foto de receita e tempo de preparo.

## Fora de escopo

- Modelos de aprendizado de máquina e IA generativa para criar receitas.
- Plano alimentar semanal e lista de compras.
- Preço e disponibilidade de ingredientes.
- Substituição automática de ingrediente dentro da receita.

## Em aberto

- Pesos da pontuação (0,1, 0,05, 0,2) e os 14 dias de "Agora não" são suposições para ajustar com o uso.
- Quantos pratos da tabela do IBGE/POF entram por tipo de refeição: número de itens e de preparações da tabela não verificado; conferir no arquivo na fase 0. Os 98 pratos do app já cumprem o critério de 15 cartas por tipo de refeição de [10](10-roadmap.md).
- Porções dos pratos do app são escolha do app (prato médio), não medida de referência; a porção sugerida na carta é recalculada pelo alvo da refeição.
- Qualidade da ligação automática prato ↔ receita do afrodite.json: medir na fase 0 quantos pratos ganham inspiração e quantas ligações estão erradas numa amostra de 30.
- Divisão do restante do dia entre refeições em partes iguais é suposição; pode virar percentual por refeição configurável.
- Mapeamento de restrições comuns (sem lactose, vegetariano) para grupos e termos da TACO precisa ser montado à mão.

## Fontes

- IBGE, Tabelas de Composição Nutricional dos Alimentos Consumidos no Brasil (POF 2008-2009, 2011): https://biblioteca.ibge.gov.br/visualizacao/livros/liv50002.pdf
- afrodite.json, README e arquivo analisado em 02/12/2026: https://github.com/adrianosferreira/afrodite.json
- TheMealDB, documentação da API (uso de teste e projetos pessoais; sem dados nutricionais descritos): https://themealdb.com/documentation — ver [12](12-bibliotecas-e-bases-de-dados.md).
- Campos de alérgenos do Open Food Facts: ver [12](12-bibliotecas-e-bases-de-dados.md).
- Pedidos do usuário no projeto, 02/12/2026.
