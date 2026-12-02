# 01 · Visão e product blueprint

## Objetivo

O app se chama **Escalada** (nome definido pelo usuário em 02/12/2026).

Definir o problema, o usuário, a proposta de valor, o escopo do MVP, as métricas de sucesso e os critérios de aceite do app. Este arquivo é o dono do escopo do produto; os demais detalham como cada parte funciona.

### Problema

Hoje o registro de dieta e de treino fica espalhado (apps comerciais diferentes, anotações, memória). Isso gera três dificuldades:

- registrar uma refeição leva tempo demais, então o registro é abandonado em dias corridos;
- não há uma visão única que cruze o que comi, como treinei e como meu peso e minhas medidas evoluíram;
- os apps comerciais guardam dados de saúde em servidores de terceiros, com anúncios ou planos pagos.

### Usuário

Um único usuário: o dono do app. Usa o celular durante o dia (muitas vezes com uma mão, na cozinha ou na academia) e o computador de vez em quando para revisar o progresso. Plataforma do celular: **Android** (confirmado pelo usuário em 02/12/2026). Mora no Brasil, então a base de alimentos padrão é brasileira, os horários seguem o fuso local e as unidades são métricas (g, ml, kg, cm).

O app sugere uma meta de calorias e macros a partir dos dados do corpo, com fórmulas citadas em [07](07-nutricao-e-macros.md) (pedido do usuário, 02/12/2026). É estimativa: o usuário edita qualquer número, e a meta de um nutricionista pode ser digitada direto.

### Proposta de valor

Um app pessoal de saúde para Android, que funciona sem internet (exceto a consulta de código de barras), guarda os dados no próprio aparelho e reúne dieta, receitas, treino, hábitos saudáveis e medidas corporais em um só lugar, com uma visão geral do dia na tela inicial. Registrar uma refeição repetida leva poucos toques; ver se o dia está dentro das metas leva um olhar.

## Decisões

| Decisão | Motivo |
|---|---|
| Um único usuário, sem cadastro de contas | É o pedido. Remove servidor de autenticação, gestão de senhas de terceiros e boa parte da superfície de ataque (ver [05](05-seguranca.md)). |
| Dados ficam no aparelho por padrão (local-first) | Dado de saúde sensível; funciona sem rede na academia. Detalhe em [02](02-arquitetura.md) e [04](04-armazenamento-de-dados.md). |
| Metas definidas manualmente no MVP | Calcular meta exige escolher fórmula e fator de atividade; isso é decisão clínica. Regra em [07](07-nutricao-e-macros.md). |
| Base de alimentos padrão: TACO, mais alimentos cadastrados pelo usuário | Alimentos brasileiros e uso gratuito; uso individual, então licença é só informativa ([12](12-bibliotecas-e-bases-de-dados.md)). |
| Sugestões por regras, sem modelo de IA no MVP | Previsível, explicável e sem enviar dados a terceiros. Ver [08](08-sugestoes-e-preferencias.md). |
| Meta diária de kcal e macros obrigatória no primeiro uso | As receitas e as sugestões dependem dela (pedido do usuário, 02/12/2026). |
| Navegação: visão geral na tela inicial e uma aba por setor | Pedido do usuário (02/12/2026). Ver [03](03-ux-ui.md). |
| App de saúde completo, com módulo de hábitos | Pedido do usuário (02/12/2026). Ver [13](13-habitos.md). |

## Requisitos

### Escopo do MVP

A lista completa de funções, com entrada e saída, está em [06](06-funcionalidades.md). Em resumo, o MVP cobre:

1. Registrar refeições com alimentos da TACO, pratos brasileiros da tabela do IBGE, produtos lidos por código de barras (Open Food Facts) ou cadastrados por mim, em gramas ou porções.
2. Ver calorias e macros do dia contra as metas.
3. Copiar uma refeição de outro dia e reusar alimentos recentes e favoritos.
4. Registrar treinos: exercício, séries, carga e repetições.
5. Registrar peso e medidas corporais.
6. Ver gráficos de peso, medidas, volume de treino e aderência à dieta.
7. Receber sugestões de receitas por tipo de refeição, deslizando para aceitar ou recusar, com porção ajustada à meta do dia; e sugestões de alimentos para fechar o dia.
8. Excluir alimentos e ingredientes de que não gosto e registrar alergias (bloqueio rígido nas sugestões).
9. Acompanhar hábitos configuráveis (água, sono, passos e hábitos livres) com sequência de dias.
10. Exportar e importar backup cifrado.
11. Trocar dados com o Health Connect: escrever peso, % de gordura, água, refeições e treinos; ler peso, % de gordura, água, sono e passos de outros apps (confirmado pelo usuário em 02/12/2026, mesmo sem relógio ou balança por enquanto).

### Métricas de sucesso

As metas numéricas abaixo são suposições iniciais minhas, para serem ajustadas pelo usuário.

| Métrica | Como medir | Meta inicial (suposição) |
|---|---|---|
| Tempo para registrar refeição repetida | Cronometrado em teste manual, do toque em "Adicionar" até salvar | ≤ 15 s |
| Tempo para registrar uma série durante o treino | Idem | ≤ 5 s |
| Tempo para escolher e registrar uma receita | Do toque na aba Receitas até registrar | ≤ 30 s |
| Dias com registro de dieta | Dias com ao menos uma refeição ÷ dias corridos, em 30 dias | ≥ 80% |
| Uso contínuo | Semanas seguidas com ao menos um treino e cinco dias de dieta registrados | 8 semanas |
| Funcionamento offline | Todas as funções do MVP em modo avião | 100% |

A definição de "aderência à dieta" é do arquivo [07](07-nutricao-e-macros.md); a exibição, do [09](09-exercicios-e-progresso.md).

### Critérios de aceite do MVP

1. Em modo avião, consigo registrar refeição, treino, peso e medida, e ver o resumo do dia.
2. Os totais do dia batem com a soma manual dos itens, com a regra de arredondamento de [07](07-nutricao-e-macros.md).
3. Uma refeição registrada às 23h50 aparece no dia em que ela foi feita, mesmo se eu viajar de fuso depois.
4. Exporto o backup, desinstalo e reinstalo o app, importo o backup com a senha correta e recupero tudo; com a senha errada, a importação falha sem alterar dados.
5. As telas principais passam nos critérios de acessibilidade de [03](03-ux-ui.md).
6. Peso registrado no app aparece no Health Connect; peso gravado por outro app no Health Connect aparece no app, sem duplicar; editar um peso no app atualiza o registro no Health Connect em vez de criar outro.
7. Nenhum dado de saúde sai do aparelho sem ação explícita minha (a única chamada de rede do MVP é a consulta do código de barras ao Open Food Facts, que envia só o número do código; o Health Connect é local e só recebe o que está em [02](02-arquitetura.md)).
8. Com uma alergia cadastrada a um ingrediente, nenhuma receita ou sugestão com esse ingrediente aparece, e registrar manualmente um alimento com ele pede confirmação.
9. Sem meta diária, a aba Receitas não mostra cartas; com meta, a porção sugerida não passa o alvo de kcal da refeição.
10. Crio um hábito sim/não, marco 3 dias seguidos e a sequência mostra 3; um dia não programado não quebra a sequência.

## Fora de escopo

- Múltiplos usuários, compartilhamento social, ranking.
- Uso em mais de um aparelho e sincronização: confirmado pelo usuário em 02/12/2026 que o app roda em um único aparelho. A troca de aparelho é feita por backup ([04](04-armazenamento-de-dados.md)).
- Prescrição de dieta ou de treino, diagnóstico, qualquer recomendação médica.
- Busca em bases online por texto (USDA, TheMealDB): próxima fase ([10](10-roadmap.md)).
- Reconhecimento de alimento por foto ou qualquer uso de IA generativa.
- Integração direta com relógios, balanças, Google Fit ou Apple Health. Dados desses aparelhos entram só pelo Health Connect.
- Micronutrientes (fibra, sódio etc.) além de exibição opcional quando a base tiver o dado: fora do MVP.
- Publicação em loja de apps.
- iPhone/iOS, web e desktop: o app é Flutter só para Android (confirmado em 02/12/2026).

## Em aberto

- Se haverá acompanhamento de nutricionista, que pediria exportação em formato específico.
- As metas numéricas de sucesso acima são palpites.

## Fontes

Documento de definição; não depende de fontes externas. As referências de produtos parecidos estão em [11](11-referencias-open-source.md).
