# 03 · UX e UI

## Objetivo

Definir navegação, fluxos principais, wireframes em texto, uso com uma mão e requisitos de acessibilidade. As regras de cálculo exibidas nas telas pertencem a [07](07-nutricao-e-macros.md) e [09](09-exercicios-e-progresso.md).

## Decisões

| Decisão | Motivo |
|---|---|
| Tela inicial de visão geral e barra inferior com 5 abas: Início, Dieta, Treino, Hábitos, Progresso; Ajustes pelo ícone no topo do Início | Pedido do usuário (02/12/2026): visão geral primeiro e uma aba por setor. A aba de comida se chamava Alimentação; o rótulo (82 dp em Inter 12) não cabia na barra em cápsula de uma tela de 360 dp, que dá 68 dp por aba ([14](14-diretrizes-de-codigo-e-design.md), seção 6). Cinco é o máximo recomendado para `NavigationBar` do Material (não verificado nesta sessão). |
| Aba Dieta com duas abas internas: Diário e Receitas | Separa registro do que comi da descoberta de receitas (deslizar para aceitar ou recusar, regras em [08](08-sugestoes-e-preferencias.md)). |
| Botão principal "Adicionar" fixo na parte de baixo do Diário e do Início | Ação mais frequente fica na zona do polegar. |
| Registro rápido antes de busca: recentes e favoritos aparecem primeiro | A maior parte das refeições se repete (suposição); reduz o tempo de registro. |
| Componentes padrão do Material 3 no Flutter (`NavigationBar`, `showModalBottomSheet`, `TextField` com teclado numérico, `showDatePicker`) | Acessíveis com TalkBack por padrão, sem biblioteca extra. |
| Tema claro e escuro pelo sistema, com troca manual em Ajustes (Sistema, Claro, Escuro; guardado em `app_meta.tema`) | Uso em academia e à noite. |
| Um único sistema visual: um estilo de botão, um de card, uma escala de raio | Consistência; definido uma vez no `ThemeData`. Com o vidro: campos 12, cartões 20, folhas e diálogos 28, botões em cápsula ([14](14-diretrizes-de-codigo-e-design.md), seção 6). |
| Paleta do manual da marca em vidro fosco, por tokens: fundo basalto, superfície grafite, superfície elevada pedra, destaque louro (bege dourado; bronze no tema claro) | O usuário testou amarelo e preto e pediu bege seguindo o manual (05/12/2026). Tokens de cor, espaço, tipo e raio em [`lib/tema.dart`](../lib/tema.dart), regras em [14](14-diretrizes-de-codigo-e-design.md), seções 6 e 7. |

## Requisitos

### Navegação

```
[ Início ]  [ Dieta ]  [ Treino ]  [ Hábitos ]  [ Progresso ]
```

- **Início (visão geral)**: cartões de hoje: calorias e macros contra a meta, refeições registradas, treino do dia, hábitos programados com registro rápido, último peso, sugestões para fechar o dia. Cada cartão abre a aba do setor. Ícone de Ajustes no topo.
- **Dieta**
  - **Diário**: refeições do dia, totais, adicionar, copiar refeição.
  - **Receitas**: cartas de receitas por tipo de refeição, deslizar para aceitar ou recusar, "Escolhidas de hoje", lista e cadastro de receitas.
  - As duas abas internas trocam só pelo toque, para o deslizar das cartas não mudar de aba.
- **Treino**: sessão em andamento ou botão para iniciar; modelos; histórico.
- **Hábitos**: hábitos com sequência e semana; criar a partir de modelo ou do zero ([13](13-habitos.md)).
- **Progresso**: peso, medidas, aderência à dieta, treino e hábitos.
- **Ajustes**: em grupos com título (revisão de UX, M8). Metas e dieta: meta diária, preferências (gosto, excluir, alergia), minhas receitas. Dados e privacidade: backup, exportar CSV, Health Connect, bloqueio, privacidade, apagar tudo. Aparência: tema.

As cinco abas têm o mesmo topo: título em Cinzel com o nome da aba. O seletor de data fica logo abaixo do título no Início e no topo do Diário (setas ‹ › e toque na data abre o seletor de data do sistema). Primeiro uso, só com o banco sem meta: boas-vindas com o logotipo, meta diária (a mesma tela de Ajustes) e restrições e alergias, com "Pular por agora" no primeiro passo; depois abre o Início e não volta. Sem meta, Receitas esconde os controles do topo e mostra só o convite para definir a meta; Hábitos sem hábito lista os modelos já tocáveis.

Atalho: o título não recolhe ao rolar, como sugeria a revisão de UX (M1). Evoluir para barra grande que recolhe se o topo pesar no uso.

### Fluxos principais

#### 1. Registrar refeição

1. Início ou Dieta → Diário → "Adicionar".
2. Escolher a refeição (café, almoço, lanche, jantar, ceia; a sugerida segue a hora atual).
3. Lista mostra abas "Recentes", "Favoritos", "Buscar" e o botão "Ler código de barras", que abre a câmera; produto não encontrado abre o formulário do rótulo (regras em [06](06-funcionalidades.md) e [07](07-nutricao-e-macros.md)). Recentes mostra a última porção de cada alimento ("150 g · 192 kcal") e um botão + que registra essa porção com um toque; no topo, "Repetir almoço de ontem" quando a mesma refeição existe no dia anterior. A busca põe primeiro os favoritos, depois o que mais registrei nos últimos 90 dias, depois o alimento-base ("Arroz, …" para "arroz"). Os alimentos comuns da TACO aparecem com nome curto ("Ovo cozido"); a folha de quantidade mostra embaixo o nome da tabela ([dados/README](../dados/README.md)).
4. Tocar no alimento abre a folha de quantidade: campo numérico + seletor de unidade (g, ml ou porção cadastrada). Abre na última quantidade e unidade usadas para esse alimento (senão 100 g), com o número selecionado para ser trocado ao digitar, e atalhos 50/100/150/200 g ou ½, 1, 2 porções.
5. Pré-visualização das calorias e macros do item.
6. "Salvar" registra e mantém a tela aberta para o próximo item, com aviso "Desfazer". O botão "Concluir · N itens · X kcal" (ou voltar) leva ao Diário, com "Desfazer" para todos por 5 s. Revisão de UX de 05/12/2026: com isso, um almoço repetido de três recentes custa 5 toques.

Atalho: em uma refeição já registrada, "Copiar para hoje" duplica todos os itens.

#### 2. Ver macros do dia

Início e Diário, sem toque adicional. No Início, o número grande é o que falta ("1.703 kcal restantes", ou "312 kcal acima da meta" em vermelho), com "1.097 de 2.800 kcal" embaixo e a barra de calorias mais alta; os macros vêm em três colunas com "faltam 80 g", barra e "81 / 161 g" (um por linha quando a fonte não deixa o nome caber). No Diário, uma linha só: "Faltam 1.703 kcal · P 80 · C 224 · G 55 g" e a barra de calorias, para o primeiro alimento subir. Sem meta, os totais. Ao passar da meta, a barra muda de padrão (listrada) além da cor, para não depender só de cor.

#### 3. Registrar treino

1. Treino → "Iniciar treino" (vazio ou a partir de um modelo).
2. "Adicionar exercício" → busca no catálogo.
3. Cada exercício mostra as séries da última sessão como referência.
4. Linha da série: carga (kg), repetições, marcador "feita". Botões − e + ajustam carga em 2,5 kg e repetições em 1 (passo de carga configurável fica para depois). Acima das séries, o cabeçalho "Série · Carga · Reps" (revisão de UX, M12); em tela estreita as repetições descem para a segunda linha com a palavra "repetições", e o cabeçalho mostra só "Série · Carga". Marcar a série dá uma vibração leve. "Descartar treino" confirma com o botão na cor de erro, como "Excluir" do hábito e "Apagar tudo".
5. Ao marcar uma série, o cronômetro de descanso começa (opcional).
6. "Finalizar" salva a sessão e mostra resumo (volume, recordes; ver [09](09-exercicios-e-progresso.md)).

#### 4. Ver progresso

Progresso → seletor de período (28 dias, 3 meses, 1 ano, tudo) → cards: peso, medidas, aderência à dieta, volume semanal, progressão por exercício. Cada gráfico tem uma tabela equivalente acessível por "Ver dados".

#### 5. Escolher receita (deslizar)

1. Dieta → Receitas. Sem meta definida, a tela mostra só "Definir meta diária".
2. Tipo de refeição no topo (padrão pela hora; troca com um toque).
3. Uma carta por vez, com a altura da área livre (revisão de UX, M9): faixa com o ícone e o nome da refeição, nome, porção sugerida (em porções ou gramas), kcal e os três macros em quatro blocos grandes, dois por linha, cada um com o percentual do alvo da refeição, e o motivo ("Por que esta: …"). O detalhe mostra "Como fazer (inspiração)" quando o prato tiver receita ligada ([08](08-sugestoes-e-preferencias.md)).
4. Deslizar para a direita ou botão ✓ "Quero"; para a esquerda ou botão ✕ "Agora não". Os dois botões se repetem no rodapé do detalhe, para decidir sem fechar a folha. Menu da carta: "Nunca mostrar", "Excluir ingrediente…". "Desfazer" após cada ação.
5. "Escolhidas de hoje" lista as aceitas; "Registrar" lança na refeição com a porção editável.
6. Com "Remover animações" ativo, a carta troca sem animação de arrasto.

#### 6. Excluir ingrediente ou registrar alergia

1. Ajustes → Preferências → "Adicionar", ou no detalhe de qualquer alimento ou ingrediente: "Não quero ver" / "Tenho alergia".
2. Busca por alimento, grupo ou termo livre.
3. A lista mostra cada preferência com o tipo e quantas receitas e alimentos ela filtra.

#### 7. Registrar hábito

No Início ou na aba Hábitos: toque no hábito sim/não marca o dia; em água, botões +250 ml e +500 ml; nos outros, o botão + abre o valor exato (no Início, o toque longo também). Para dias passados, escolha o dia no seletor do Início ou no calendário do detalhe do hábito. Regras em [13](13-habitos.md).

#### 8. Conectar ao Health Connect

1. Na configuração inicial (ou em Ajustes → Health Connect), o app explica em uma tela quais dados lê e escreve.
2. "Conectar" abre a tela de permissões do Health Connect.
3. Ao voltar, Ajustes mostra o estado de cada tipo: concedido, negado ou indisponível, com botão para abrir as permissões de novo.
4. Peso importado de outro app aparece no histórico com a origem ("da balança X") e pode ser descartado.

### Wireframes em texto

#### Início (visão geral)

```
┌──────────────────────────────┐
│  ‹   Ter, 2 dez   ›          │
│                              │
│  Calorias   1.420 / 2.200    │
│  ████████████░░░░░░  65%     │
│  Proteína    98 / 160 g      │
│  ███████████░░░░░░░          │
│  Carbo      150 / 230 g      │
│  Gordura     45 / 70 g       │
│                              │
│  Refeições 3 de 5 · Treino A │
│                              │
│  Hábitos de hoje             │
│  Água   1.250 / 2.000 ml [+] │
│  Sono   7 h 10  ✓            │
│  Sem refrigerante  [ ]       │
│                              │
│  Peso   — kg (há 2 dias)     │
│                              │
│        [ + Adicionar ]       │
├──────────────────────────────┤
│ Início Alim. Treino Háb. Prog│
└──────────────────────────────┘
```

(Valores ilustrativos de layout, não dados nutricionais.)

#### Receitas (carta)

```
┌──────────────────────────────┐
│  Almoço ▾        Escolhidas 2│
│ ┌──────────────────────────┐ │
│ │ ☕ Almoço                 │ │
│ │ Nome da receita          │ │
│ │ 1,5 porção · 25 min      │ │
│ │ ▌— kcal      ▌— g prot.  │ │
│ │ ▌— % do alvo ▌— % do alvo│ │
│ │ ▌— g carb.   ▌— g gord.  │ │
│ │ Por que esta: …          │ │
│ │                          │ │
│ │ Toque para ver …       › │ │
│ └──────────────────────────┘ │
│   [ ✕ Agora não ] [ ✓ Quero ]│
│   ⋯ Nunca mostrar · Excluir  │
│     ingrediente · Desfazer   │
└──────────────────────────────┘
```

#### Folha de quantidade

```
┌──────────────────────────────┐
│ Arroz, tipo 1, cozido   ☆    │
│ Fonte: TACO                  │
│                              │
│ Quantidade  [ 150 ]  [ g ▾ ] │
│                              │
│ kcal  —   P  —   C  —   G  — │
│                              │
│ [ Cancelar ]     [ Salvar ]  │
└──────────────────────────────┘
```

#### Sessão de treino

```
┌──────────────────────────────┐
│ Treino A          00:42:10   │
│                              │
│ Agachamento livre            │
│ Última vez: 3×8 @ 60 kg      │
│ Série   Carga        Reps    │
│  1  [−] 60 kg [+]  [−] 8 [+] ✓│
│  2  [−] 60 kg [+]  [−] 8 [+] ✓│
│  3  [−] 60 kg [+]  [−] 8 [+] ○│
│  + série                     │
│                              │
│ Descanso  01:12  [ pular ]   │
│                              │
│ [ + Exercício ] [ Finalizar ]│
└──────────────────────────────┘
```


### Uso com uma mão

1. Ações primárias (Adicionar, Salvar, marcar série, Finalizar) ficam no terço inferior da tela. Formulários de tela cheia (meta, novo hábito, nova receita, novo modelo, novo alimento) têm um padrão só (revisão de UX, M13): botão cheio "Salvar …" fixo embaixo da lâmina de vidro, que sobe com o teclado, com o erro logo acima dele (`LaminaComAcao` em `lib/telas/comum.dart`). Ao abrir, o formulário fecha o aviso da tela anterior, que cobriria o botão.
2. Folhas e diálogos abrem de baixo para cima.
3. Nada de gesto obrigatório: toda ação feita por deslizar também tem botão.
4. O botão flutuante das abas e telas de lista vira só o ícone enquanto a lista desce e volta com o rótulo ao subir (revisão de UX, M4: no estado vazio e com fonte grande ele cobria texto). Recolhido, o nome fica na dica e no TalkBack.

### Acessibilidade

1. Alvos de toque com pelo menos 48 × 48 dp (padrão do Material; acima do mínimo de 24 × 24 px do WCAG 2.2, critério 2.5.8).
2. Contraste mínimo 4,5:1 para texto e 3:1 para componentes de interface e partes de gráfico (WCAG 2.2, critérios 1.4.3 e 1.4.11), nos dois temas.
3. Tamanho de fonte do sistema até 200% (`MediaQuery.textScaler`) sem texto cortado nem sobreposto; telas com rolagem vertical em vez de altura fixa. Testar também com "Tamanho da exibição" no máximo. `test/transbordo_test.dart` monta as telas principais e a folha de quantidade em 360 dp com 100, 130, 150 e 200% e em 320 dp.
4. Estilos de texto do `TextTheme`, sem tamanho fixo que ignore a escala do sistema.
5. Barras de calorias e macros andam até o valor novo em 200 ms, e o número grande de "kcal restantes" conta até ele no mesmo tempo (revisão de UX, M10). Com "Remover animações" ativado no Android (`MediaQuery.disableAnimations`), os dois mudam na hora; as transições de folha seguem o sistema. Vibração leve ao marcar série, ao registrar ou marcar hábito pelo botão redondo e ao salvar na folha de quantidade.
6. Tema inicial segue o sistema (`ThemeMode.system`); com "Texto de alto contraste" do Android, barras e botões mantêm bordas visíveis.
7. Status por cor sempre acompanhado de texto ou padrão (ex.: "acima da meta" e barra listrada).
8. Ordem de navegação do TalkBack segue a ordem visual; controles agrupados com `Semantics` quando necessário; foco visível com teclado físico. Nada que muda a cada segundo fica em região viva: o descanso do treino é anunciado no início, aos 10 s e no fim.
9. Gráficos têm resumo em texto e tabela equivalente.
10. Campos têm rótulo visível (`labelText`); erros de validação aparecem abaixo do campo e são anunciados pelo TalkBack (`SemanticsService.announce` ou `errorText`).
11. Localidade `pt_BR` (`flutter_localizations`); números formatados com `NumberFormat` do pacote `intl` em pt-BR.

### Estados de carga

Toda tela que lê do banco tem três estados além do conteúdo: espera (indicador só depois de 300 ms, para não piscar), vazio (texto que diz o que fazer) e erro de leitura ("Não foi possível ler os dados", com "Tentar de novo" nas abas). Um erro nunca aparece como lista vazia ou "0 kcal" (`estadoDeCarga` em `lib/telas/comum.dart`).

## Fora de escopo

- Widgets da tela inicial do sistema, atalhos de voz, relógio.
- Personalização de layout ou de abas.
- Ilustrações e mascote; o app usa ícones e fotos só quando o catálogo tiver imagem de origem conhecida ([12](12-bibliotecas-e-bases-de-dados.md)).
- Onboarding com tour das abas: o primeiro uso pede apenas metas e restrições.

## Em aberto

- Lista de refeições do dia (café, almoço, lanche, jantar, ceia) é suposição; pode ser editável em Ajustes.
- Passo padrão de carga (2,5 kg) é suposição; depende das anilhas disponíveis.
- Teste com leitor de tela real (TalkBack, no Android) precisa acontecer antes de fechar o MVP.

## Fontes

- WCAG 2.2 (W3C): https://www.w3.org/TR/WCAG22/ — critérios citados por número; não abri a página nesta pesquisa, os números vêm do meu conhecimento da norma (não verificado nesta sessão).
- Padrões de registro rápido observados em OpenNutriTracker e Liftosaur: ver [11](11-referencias-open-source.md).
