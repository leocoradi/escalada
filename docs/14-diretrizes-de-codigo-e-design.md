# 14 · Diretrizes de código e design

## Objetivo

Registrar como o código do Escalada é escrito e como a interface é desenhada. O usuário pediu (02/12/2026) a lógica de programação do repositório [ponytail](https://github.com/DietrichGebert/ponytail) e, para a aparência, os repositórios [modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance), [taste-skill](https://github.com/Leonxlnx/taste-skill) e [impeccable](https://github.com/pbakaus/impeccable). Três deles são escritos para web; este documento traduz para Flutter o que se aplica e lista o que fica de fora. Cores e fontes pertencem ao manual da marca ([brand/manual](../brand/manual/manual-da-marca.html)); este documento só diz como elas entram no código.

Versões lidas em 02/12/2026: ponytail 5 (skill `ponytail`, `ponytail-review`, `ponytail-debt`), impeccable 4.13.0, taste-skill 2.5.1, modern-web-guidance com `skill-version 2026_11_26`.

## Decisões

| Decisão | Motivo |
|---|---|
| O ponytail vale integralmente para o código | É um método de trabalho, sem stack própria; não conflita com Flutter. |
| Da parte visual, a base é a referência Android do impeccable | É o único dos três com regras para app nativo (Material 3, Flutter incluído). |
| Do taste-skill, só a camada de texto e de microinteração | O resto é para site de empresa (hero, seções, fotos de banco, efeitos de shader). |
| Do modern-web-guidance, só os princípios de acessibilidade e cor | As APIs (CSS, `<dialog>`, `popover`, container queries) não existem em Flutter. |
| Do mobile-app-ui-design, as regras de layout e conteúdo que valem para app nativo | É a única referência feita para app de celular (pedido do usuário, 02/12/2026), mas é uma skill para protótipo em React e Tailwind; não traz regra de Android, de folha inferior, de número digitado nem de movimento. |
| Do liquidglassdesign.com, o vidro como linguagem visual principal: fundo com profundidade, cartões, campos, folhas, diálogos e botões de vidro, e as barras de vidro desfocado | Pedido do usuário (02/12/2026): primeiro só a barra de abas; depois "UX e UI no estilo liquid glass" (PR #13, só as barras); depois "o liquid glass ainda não entrou como UI principal". O site é uma galeria do material Liquid Glass da Apple e não fala de Android; o que vale são as regras de uso e a conferência de contraste. |
| Ícones do Tabler (`flutter_tabler_icons`), não os do Material | Pedido do usuário (02/12/2026). Traço uniforme de 2 px combina com o desenho de linha do manual; pacote de fonte de ícones, sem dependência ([12](12-bibliotecas-e-bases-de-dados.md)). |
| Material 3 do pacote `material_ui`, tema em [`lib/tema.dart`](../lib/tema.dart) | No Flutter 3.50 o Material saiu do framework para esse pacote. Um tema único evita cor e raio soltos nas telas. |

## Requisitos

### 1. Código (ponytail)

Antes de escrever, ler a tarefa e o código que ela toca e listar onde a mudança precisa chegar: chamadores, testes, migrações do drift, `AndroidManifest.xml`, documentação. Depois, parar no primeiro degrau que resolve por completo:

1. Precisa existir? O que ninguém pediu fica fora e é citado em uma linha no PR.
2. Já existe no projeto (repositório, helper, widget, padrão)? Usar do mesmo jeito.
3. Flutter, Dart ou Material já fazem? Usar (`showDatePicker`, `showModalBottomSheet`, `SnackBar`, `Isolate.run`).
4. Dependência já instalada? Usar. Não adicionar pacote para poucas linhas (exemplo: o UUID v4 está em [`lib/util/ids.dart`](../lib/util/ids.dart), 10 linhas, sem pacote `uuid`).
5. Cabe em uma linha legível? Uma linha.
6. Só então, o mínimo de código novo.

Regras que valem sempre:

- Terminar tudo que a tarefa exige, inclusive chamadores e testes quebrados pela mudança.
- Sem abstração, interface com uma implementação só, opção ou configuração "para depois". Manter as camadas do doc [02](02-arquitetura.md): telas → regras de domínio (Dart puro) → repositórios → banco; Health Connect só pelo serviço dele.
- Lógica não trivial (condicional, laço, parser, dinheiro, segurança, migração, importação de dados) leva um teste pequeno em `test/`.
- Atalho com limite conhecido leva o comentário `// shortcut: <limite>, <quando evoluir>`. A lista de atalhos sai de `git grep -nE '// ?shortcut:'`.
- Comentário explica só o porquê que o código não mostra, em português.
- Nunca cortar: validação de dado externo (Health Connect, Open Food Facts, arquivo de backup), tratamento de erro que evita perda de dados, segurança, acessibilidade.
- Revisão de PR na ordem do `ponytail-review`: correto, seguro, aguenta a carga (aqui: um usuário, um aparelho), testado, rápido, enxuto. Cada achado com um caso concreto.

Nomes em português no domínio (tabelas, classes, telas), como nos docs. APIs de terceiros mantêm o nome original.

### 2. Interface: o que vem do impeccable (Android)

O app está no modo **Operate** do impeccable: a pessoa está numa tarefa (registrar comida, série, hábito). Familiaridade é qualidade; a marca aparece em detalhes precisos, não em decoração.

| Regra do impeccable | Como fica no Flutter |
|---|---|
| Material 3 governa estrutura, navegação e interação | `NavigationBar` com 5 destinos (doc [03](03-ux-ui.md)), `AppBar`, `FloatingActionButton.extended` para a ação principal da tela, `showModalBottomSheet`, `AlertDialog` só para decisão que precisa interromper (restaurar backup, excluir). |
| Voltar do sistema sempre funciona | Sem `PopScope(canPop: false)` fora de formulário com dado não salvo. |
| Edge-to-edge e insets | `SafeArea` e `MediaQuery.viewInsetsOf(context)` nas folhas com teclado. |
| Alvo de toque de 48 × 48 dp | `minimumSize: Size(64, 48)` nos botões do tema; `ListTile` já tem 48 dp. |
| Escala de tipo do Material, em sp | Só `Theme.of(context).textTheme.<papel>`; nunca `fontSize` na tela. Mapeamento do manual: `headlineMedium` Cinzel 28, `titleLarge` Cinzel 20, `displaySmall` Inter 32 (número de destaque), `bodyLarge` Inter 16, `labelMedium` Inter 12. |
| Papéis de cor, não hex na tela | `colorScheme.primary`, `onSurfaceVariant`, `surfaceContainer`... Cores dos macros por `Theme.of(context).extension<CoresMacros>()`. Hex só em `tema.dart`. |
| Tema escuro de primeira classe | Dois esquemas completos no `tema.dart`; o escuro é o principal (manual). |
| Dynamic Color (Material You) "onde couber" | **Não usado**: a paleta do manual da marca (basalto, grafite, mármore e louro) é a identidade do app. |
| Elevação tonal, sem sombra arbitrária | `Card(elevation: 0)` com a cor de vidro do tema (seção 6); só o botão flutuante mantém a sombra padrão do Material. |
| Snackbar para aviso passageiro | `SnackBar` flutuante, com "Desfazer" onde a ação for reversível. |
| Movimento Material, respeitando "Remover animações" | Transições padrão do `MaterialPageRoute`. Animação própria checa `MediaQuery.disableAnimationsOf(context)` (doc [03](03-ux-ui.md), fluxo 5). |
| Todo componente tem estados (padrão, foco, desabilitado, carregando, erro, vazio) | Botão desabilitado durante tarefa longa, `LinearProgressIndicator` na `AppBar`, texto de lista vazia que ensina o próximo passo, erro do campo no `errorText`. |
| Estado vazio ensina a interface | Exemplo: "Nenhum peso ainda. Registre o primeiro pelo botão abaixo...". |
| Verificar no aparelho, com tema escuro e fonte 1,3× | Checklist do doc [15](15-build-e-assinatura.md). |

Proibições do `craft-floor` do impeccable que valem para app: cards iguais de ícone + título + texto como estrutura da tela; card dentro de card; texto em gradiente; barra colorida de um lado só de um card; vidro e blur decorativos; emoji no lugar de ícone (usar `TablerIcons.*`, um traço só); fonte de display em botão, rótulo ou número (Cinzel só em título curto, como o manual já diz).

### 3. Interface: o que vem do taste-skill

| Regra | Como fica no app |
|---|---|
| Texto direto, sem frase de efeito; cada título nomeia uma coisa | Títulos de tela e seção são substantivos: "Peso", "Histórico", "Refeições". |
| Botão = verbo + o que a pessoa recebe, 1 a 5 palavras | "Registrar peso", "Exportar backup", "Restaurar". Nunca "Saiba mais" ou "OK" solto. |
| Uma ação principal por tela, com a mesma palavra em todo lugar | Um FAB por tela; o mesmo verbo no FAB, na folha e no aviso. |
| Interface 90 a 95% neutra, um acento só | Louro (bege dourado) no escuro e bronze no claro, só em botão principal, seleção e estado. Macros têm cores fixas de dados (`CoresMacros`). |
| Nunca violeta ou lavanda | Já garantido pela paleta. |
| Microinteração com tempos curtos (150 ms entrada, 120 ms saída, 90 ms toque) | O ripple e as transições do Material já ficam nessa faixa; animação própria usa `Durations.short3`/`short4` (150/200 ms). |
| Movimento só com propósito; nada se move ao rolar | Sem animação de entrada em lista nem parallax. |
| Erro abaixo do campo, só ao enviar | `errorText` preenchido no "Salvar", não a cada tecla. |
| Rótulo visível em todo campo | `InputDecoration(labelText: ...)` sempre; sem campo só com placeholder. |

### 4. Interface: o que vem do mobile-app-ui-design

| Regra da referência | Como fica no app |
|---|---|
| Espaçamento em grade de 8 (com 4 e 12 permitidos): 8, 12, 16, 24, 32 | Só esses valores em `EdgeInsets` e `SizedBox`. Grupos relacionados ficam mais perto que grupos diferentes (ex.: 8 dentro do cartão, 16 entre cartões, 24 entre seções de formulário). |
| No máximo 4 tamanhos de fonte por tela | Os papéis do `textTheme` já limitam; uma tela usa título, corpo, valor e legenda. |
| O valor pesa mais que o rótulo | Nas barras do dia o número usa `bodyLarge` e o rótulo `bodyMedium`; "Calorias" nunca maior que "1.420". |
| Números com algarismos de largura fixa | `fontFeatures: tabular` já está no tema (`bodyLarge`, `bodyMedium`, `displaySmall`). |
| Ação principal na zona do polegar (terço de baixo) | FAB "Adicionar" no Início e no Diário; "Salvar" no pé das folhas. |
| Escolha por toque em vez de digitação quando a resposta é uma lista curta | Sexo, atividade, objetivo e ritmo no cálculo da meta são botões; altura, peso e % de gordura são digitados porque pedem precisão. Nada de controle deslizante para dado frequente. |
| Busca nunca abre vazia | Adicionar alimento abre em "Recentes" e "Favoritos" antes de qualquer letra. |
| Estado vazio com orientação e ação | Diário vazio diz onde tocar; lista sem resultado aponta para "Cadastrar alimento". |
| Conteúdo importante sem toque extra | Barras do dia aparecem no Início e no Diário, sem abrir detalhe (doc [03](03-ux-ui.md), fluxo 2). |
| 60/30/10 de cor | Já é a paleta: superfícies grafite (calcário no claro), texto, e o louro só no acento e nos brilhos. |
| Cada passo explicado no fim de um fluxo | Depois do cálculo da meta, um cartão mostra basal, gasto do dia e ajuste antes de salvar. |
| Alvo de toque de 44 pt | Fica o de 48 dp do Material, que é maior. |

Não se aplica: Tailwind, Lucide, Recharts, variáveis CSS, `rounded-2xl`, desfoque de vidro fora das barras (seção 6), brilho atrás de elementos (o app tem dois brilhos difusos no fundo, seção 6), gradientes, sombras com tom (o app usa elevação tonal sem sombra), padding de seção de 80 a 96 px e de cartão de 24 a 32 px (medidas de página web; no celular de 360 dp o cartão fica em 16), largura base de 375 px do iPhone SE e as convenções visuais por setor ("saúde: ilustrações amigáveis"), que o manual da marca substitui.

### 5. Interface: o que vem do modern-web-guidance

| Princípio | Como fica no app |
|---|---|
| Contraste 4,5:1 em texto e 3:1 em borda de componente e ícone | Pares conferidos no manual; os tons do tema claro que não estão no manual foram calculados: `onSurfaceVariant` #4A5058 sobre Calcário 7,2:1, erro #9A3B2A 6,1:1, `outline` #6B7178 4,4:1. |
| Respeitar o tamanho de texto do sistema | Tipos em sp pelo `textTheme`; nada de `textScaler` fixo. |
| Nome acessível para todo controle | `tooltip` em botão só de ícone; `semanticsLabel` em indicador de progresso. |
| Anúncio de erro e mudança de estado | `SnackBar` e `errorText` são lidos pelo TalkBack. |
| Informação não depende só de cor | Barra de macro acima da meta muda de padrão, não só de cor (doc [03](03-ux-ui.md)). |
| Gráfico tem tabela equivalente | "Ver dados" em cada gráfico do Progresso (doc [03](03-ux-ui.md)). |

### 6. Interface: o que vem do liquidglassdesign.com

| Regra do site | Como fica no app |
|---|---|
| "Glass is for the layer that floats above content, not for the content itself" | Duas receitas de vidro (`ReceitaVidro` em [`lib/tema.dart`](../lib/tema.dart)): desfoque do que fica atrás, uma matriz de cor que satura esse fundo (como a vibração do vidro do iOS) e uma tinta translúcida por cima. **Barras** (widget `Vidro` em [`lib/telas/comum.dart`](../lib/telas/comum.dart)): a cápsula das abas (raio 28, altura 64, 4 dp das laterais, 8 dp do pé) e o topo das cinco abas, com desfoque 20, saturação 1,8 (1,6 no claro), o brilho do que passa por baixo comprimido para uma faixa (escuro: 40% do brilho mais 8; claro: 32% mais 172, de 255) e tinta `surfaceContainer` a 30%. **Cartões** (`CartaoVidro`, no lugar do `Card`): desfoque 12, saturação 1,6 (1,4 no claro), brilho do fundo comprimido (escuro: 36% mais 8; claro: 60% mais 100) porque o mármore atrás é vivo, tinta da superfície a 40% (no claro, branco a 40%) com o reflexo branco do alto (5% no escuro, 35% no claro) pintado por baixo do conteúdo, e a sombra só do lado de fora (`SombraDeFora`), para não escurecer o que se vê através do vidro. Os cartões de uma página dividem uma captura do fundo (`BackdropGroup` no `FundoEscalada` e `BackdropFilter.grouped`), e como o filtro é igual o motor faz um só desfoque; as barras ficam fora do grupo porque passam por cima dos cartões. Cartão dentro de outro vidro fica sem desfoque (superfície a 86%). **Lâmina de vidro** (`LaminaDeVidro`): o corpo inteiro das telas de formulário, lista e texto (Ajustes, meta, perfil, preferências, receitas, hábito, modelo, medidas, busca de alimento, exportar, apagar, Health Connect, privacidade) sobre um só cartão de vidro, a 8 dp do fundo. Campos, botão contornado e segmentos sem seleção: superfície a 86% sem desfoque (`corPainel`); folhas e diálogos quase opacos (`corFolha`, 94%, porque têm formulário); botão flutuante tingido do acento a 94%. Cartões, folhas, diálogos, botão flutuante e cápsula usam a `BordaDeVidro`: fio de 1,5 dp em degradê na aresta (`arestaVidro`: branco a 55% no canto do alto à esquerda passando a louro a 45% no canto oposto; no claro, branco passando a grafite a 18%), um brilho difuso de 8 dp por dentro da aresta (a luz que a borda curva, no lugar da refração) e um segundo fio fraco por dentro, no alto (a espessura do vidro). O topo das abas tem o fio de baixo no acento a 35%. |
| Vidro em "one or two layers"; "glass on glass on glass reads as a demo" | Duas camadas no máximo: cartão sobre o fundo e barra sobre o cartão. |
| Vidro precisa de algo atrás para aparecer | `FundoEscalada` com o `PintorFundo` em [`lib/tema.dart`](../lib/tema.dart): a cor de base, três manchas de luz fortes (`manchasDoFundo`: louro no alto à esquerda e embaixo, o azul da gordura do manual à direita) e por cima a textura de mármore ([`assets/fundo/marmore.png`](../assets/fundo/marmore.png), só alfa, gerada por [`tool/marmore/gerar_marmore.py`](../tool/marmore/gerar_marmore.py): veios principais e cruzados por turbulência, veios finos e nuvens), pintada na cor do tema (`corDoMarmore`: mármore a 26% no escuro, grafite a 22% no claro). Fora do vidro o mármore fica nítido; atrás dele, desfocado e com a cor mais viva, principalmente ao rolar. A textura é carregada uma vez (`marmoreDoFundo`) e o fundo fica numa camada própria (`RepaintBoundary`): a rolagem não o repinta. Entra pela transição de página do tema, então toda rota tem o fundo e o `Scaffold` é transparente. **Regra (escolha do usuário em 05/12/2026):** o fundo é vivo e texto pequeno nunca fica direto sobre ele; fica em cartão, lâmina, campo, botão com fundo ou barra. Direto no fundo só ficam títulos grandes (Cinzel 20 sp seminegrito para cima), que pedem 3:1. Botão de texto solto vira contornado (o "Novo modelo" do Treino). [`test/texto_sobre_vidro_test.dart`](../test/texto_sobre_vidro_test.dart) abre as abas, Ajustes, a sessão de treino, a busca e 14 telas com dados de exemplo e acusa todo texto pequeno sem uma dessas superfícies por baixo. |
| Conferir cada superfície de vidro contra "the busiest background it can land on" | [`test/barra_de_vidro_test.dart`](../test/barra_de_vidro_test.dart) pinta o fundo de verdade (com o mármore) em 412, 360 e 320 dp, acha o pixel mais claro (escuro) ou mais escuro (claro) e exige, nos dois temas, 3:1 para o título (`onSurface`) sobre esse ponto e 4,5:1 para `onSurface`, `onSurfaceVariant` e `primary` através do cartão de vidro (a mesma matriz, tinta e reflexo, calculados na CPU) e sobre o campo; para as seleções tonais e o fundo do "Quero" das receitas; para o texto das folhas e o rótulo do botão flutuante sobre preto e branco puros; e para os rótulos das barras (inclusive o "Hoje" do topo, no acento) através do vidro de barra sobre o fundo, o cartão, o texto que vira mancha no desfoque (35% da área), um botão do acento (75%) e uma barra de macro (25%). O desfoque só tira médias, então não cria cor fora das que estão atrás. |
| Respeitar "Reduce Transparency" e "Increase Contrast" | O Android não tem "reduzir transparência". O mais próximo é o texto de alto contraste (`MediaQuery.highContrastOf`): com ele ligado, as barras e os cartões ficam sólidos e com contorno, sem desfoque, o conteúdo não passa por baixo das barras e o fundo fica só na cor de base. |
| Refração, brilho especular que segue a inclinação, tinta que se adapta | A refração de verdade (o fundo entortado na borda) pede `ImageFilter.shader`, que só roda no Impeller e não roda no `flutter test`; fica fora, e o brilho difuso da aresta faz o papel dela. O brilho que segue a inclinação pede sensor de movimento e repintura por quadro, com custo de bateria: fora. Pacotes de "liquid glass" para Flutter também ficam fora (dependência para um efeito decorativo). |

Detalhe de implementação: o `Scaffold` com `extendBody` soma a altura da barra só ao `padding`, e o botão flutuante das telas internas usa o `viewPadding`. A `PrincipalTela` copia essa altura para o `viewPadding`, e as listas das abas somam `MediaQuery.paddingOf(context).bottom` à folga inferior e `MediaQuery.paddingOf(context).top` à superior; esse `top` só existe abaixo do `Scaffold` da aba (por isso o `Builder` na aba Treino). O mesmo teste confere que o botão "Adicionar" fica acima da barra, que a lista começa atrás da barra do topo e que os cinco rótulos cabem sem quebra numa tela de 360 dp; foi esse limite que trocou "Alimentação" (82 dp em Inter 12) por "Dieta" ([03](03-ux-ui.md)). A lente da aba escolhida é cheia do acento, com o ícone na cor sobre o acento. Os rótulos das abas nunca quebram no meio da palavra: aparecem com a fonte do sistema se couberem, senão em 100%, senão a barra mostra só os ícones (o nome fica na dica do toque longo e no TalkBack); em 360 dp com fonte 100% aparecem.

### 7. Tokens de design (princípios do Styled System)

Pedido do usuário (05/12/2026): tokens semânticos e escalas consistentes, como o `theme` do [Styled System](https://github.com/styled-system/styled-system). O Styled System é uma biblioteca de React; no Flutter os mesmos princípios ficam no `ThemeData` de [`lib/tema.dart`](../lib/tema.dart), sem dependência nova.

| Escala do Styled System | No app | Valores |
|---|---|---|
| `colors` (primitivas) | `Cores` | As cores do manual da marca v1.1 (basalto, grafite, pedra, linha, mármore, veio, louro, bronze, calcário). As telas nunca usam `Cores` direto. |
| `colors` (semânticas) | papéis do `ColorScheme` | fundo = `surface`; superfície (cartões, campos) = `surfaceContainerLow`; barras = `surfaceContainer`; superfície elevada (folhas, diálogos) = `surfaceContainerHigh`; destaque = `primary` (louro `#B4A482` no escuro, bronze `#6E5E3C` no claro, do manual da marca); seleção tonal = `secondaryContainer`; texto = `onSurface`; texto secundário = `onSurfaceVariant`; linha = `outlineVariant`. Macros: `CoresMacros`. |
| `space` | `Espaco` | `x1` 4, `x2` 8, `x3` 12, `x4` 16, `x6` 24, `x8` 32 dp; `folgaBotao` 96 (fim de lista com botão flutuante); `recuoIcone` 12 (folga do ícone de 24 na caixa de 48 do `IconButton`, usada para alinhar o ícone do fim da linha com a borda do conteúdo). |
| `fontSizes` e `lineHeights` | `Tipo`, aplicado no `TextTheme` | legenda 12/16, corpo 14/20, corpo grande 16/24, seção 20/28 (Cinzel), título 28/36 (Cinzel), número 32/40. As telas usam só os estilos do `TextTheme`. |
| `radii` | `Raio` | campo 12, cartão 20, folha 28; botões em cápsula. |
| variantes de componente | temas de componente no `ThemeData` | um estilo de cartão, de campo, de botão e de folha, definidos uma vez. |

Regras: margens, recuos e vãos nas telas só com `Espaco` (nada de `EdgeInsets.all(16)`); raio só com `Raio`; cor só pelo `ColorScheme` ou `CoresMacros`. Ficam fora da escala as medidas de componente que não são espaço (altura de gráfico, largura das colunas da linha de série, tamanho de ícone e de ponto nos gráficos).

Alinhamento e transbordo: [`test/transbordo_test.dart`](../test/transbordo_test.dart) monta as abas, a busca de alimento e a sessão de treino com dados de exemplo numa tela de 360 dp, com a fonte do sistema em 100% e 130%, e falha em qualquer transbordo. Foi esse teste que achou a linha de série 40 dp mais larga que a tela de 360 dp (agora as repetições descem para uma segunda linha quando não cabem), o título da busca e a barra das receitas passando por baixo dos ícones (agora cortam com reticências) o rótulo "Progresso" quebrando na barra de abas com fonte maior ou com o tamanho da exibição no máximo (320 dp) e o nome do macro quebrando nas barras do dia com fonte 150% ("Caloria s"; agora o valor desce para a linha de baixo). O teste também roda em 320 dp e com fonte 150%, e confere que nenhum rótulo das abas e das barras de macros quebra no meio da palavra.

## Fora de escopo (não se aplica ao Flutter)

- **modern-web-guidance**: quase todo o conteúdo é API de navegador: `<dialog>`, `popover`, `:has()`, container queries, `@layer`, view transitions, scroll-driven animations, `color-scheme`, `forced-colors`, `<meta name="text-scale">`, Core Web Vitals, PWA, WebMCP, web components, extensões do Chrome. A ferramenta `npx modern-web-guidance` também não se aplica, porque só busca guias para web.
- **taste-skill**: estrutura de site (hero, "uma seção por tela", bordas iguais em 1440 px), fotografias e ícones de marcas reais, efeitos de shader e WebGL, "momentos" de página, hover (não existe em toque), endereço e contato, o portão de verificação `gate.mjs` que roda num Chrome.
- **impeccable**: comandos que dependem do navegador (`live`, `generate`, `impeccable shot`, detector de CSS), modos Persuade e Experience, conselho de tablet e dobráveis (o app roda em um celular; a tela continua sem quebrar em outros tamanhos porque usa só layouts flexíveis do Material).
- **ponytail**: os hooks e a barra de status são para o agente de código, não para o app.

## Em aberto

- Trocar tema claro/escuro manualmente em Ajustes (doc [03](03-ux-ui.md)) entra na fase 1.
- Ícone monocromático do Android 13+ ainda não existe (brand/final/LEIA-ME.md).

## Fontes

- ponytail, `skills/ponytail/SKILL.md`, `skills/ponytail-review/SKILL.md`, `skills/ponytail-debt/SKILL.md`: https://github.com/DietrichGebert/ponytail
- impeccable, `reference/android.md`, `reference/operate.md`, `reference/craft-floor.md`, `reference/audit.native.md`: https://github.com/pbakaus/impeccable
- taste-skill, `references/copy.md`, `references/system.md`, `references/motion.md`: https://github.com/Leonxlnx/taste-skill
- mobile-app-ui-design, `SKILL.md`, `README.md`, `references/industry-conventions.md` (MIT): https://github.com/ceorkm/mobile-app-ui-design
- Tabler Icons (MIT): https://github.com/tabler/tabler-icons
- liquidglassdesign.com, página inicial e "What is Liquid Glass" (revisada em 03/08/2026), lidas em 02/12/2026: https://liquidglassdesign.com/what-is-liquid-glass
- modern-web-guidance, `guides/accessibility/accessibility.md`, `guides/visual-design/color.md`, `guides/accessibility/respect-os-text-scale.md`: https://github.com/GoogleChrome/modern-web-guidance
