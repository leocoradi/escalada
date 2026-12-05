# 06 · Funcionalidades

## Objetivo

Listar as funções por módulo, com prioridade e com a entrada e a saída de cada uma. Este arquivo é o dono da lista de funções; as regras de cálculo ficam nos arquivos referenciados.

Prioridades: **MVP**, **Próxima** (fase 2), **Depois** (fase 3 ou sem data). As fases estão em [10](10-roadmap.md).

## Decisões

| Decisão | Motivo |
|---|---|
| Registro manual, reuso e leitura de código de barras no MVP (pedido do usuário, 02/12/2026) | A leitura de código de barras usa rede só na consulta do produto; sem rede, o código fica pendente e o usuário pode digitar os valores do rótulo. |
| Calculadora de meta no MVP, sempre editável | Pedido do usuário (02/12/2026): pedir os dados do corpo e calcular com fórmulas citadas ([07](07-nutricao-e-macros.md)). |
| Modelos de treino no MVP | Treinos se repetem; sem modelo, cada sessão exige montar a lista. |

## Requisitos

### Módulo Dieta

| Função | Prioridade | Entrada | Saída |
|---|---|---|---|
| Buscar alimento | MVP | Texto (sem acento e caixa) | Lista de alimentos do catálogo e próprios, favoritos e recentes primeiro |
| Registrar alimento em refeição | MVP | Alimento, quantidade, unidade, tipo de refeição, data | Registro com gramas e snapshot nutricional; total do dia atualizado |
| Editar ou excluir registro | MVP | Registro, nova quantidade ou exclusão | Registro atualizado ou marcado como excluído; "Desfazer" por 5 s |
| Copiar refeição | MVP | Refeição de origem, data de destino | Nova refeição com os mesmos itens |
| Cadastrar alimento próprio | MVP | Nome, base (100 g/100 ml), kcal, P, C, G (opcionais com aviso) | Alimento com origem `usuario` |
| Cadastrar porção | MVP | Alimento, nome, gramas | Porção disponível no seletor de unidade |
| Favoritar alimento | MVP | Alimento | Alimento aparece em Favoritos |
| Registro rápido de calorias | MVP | kcal e macros opcionais, refeição | Registro sem alimento de catálogo, marcado "rápido" |
| Ler código de barras | MVP | Imagem da câmera ou código digitado | 1) busca na base local (produtos já salvos); 2) Open Food Facts; 3) se não houver ou faltar kcal/macros, formulário com os campos do rótulo (por 100 g ou por porção) salvo com o código de barras. Produto salvo na base local; próxima leitura do mesmo código funciona sem rede |
| Ler rótulo por foto | Fase 2 | Foto da tabela nutricional (câmera ou galeria) | No formulário do rótulo, o texto é reconhecido no aparelho (ML Kit) e preenche porção, kcal, proteína, carboidrato e gorduras totais; a pessoa confere e salva. Tabela de 2022 (com coluna "100 g" ou "100 ml") preenche "Valores por 100"; formato antigo preenche "Por porção". A foto é apagada depois da leitura. Campo não encontrado fica como estava |
| Buscar na USDA | Próxima | Texto em inglês | Alimento da FDC copiado para a base local |
| Micronutrientes | Depois | — | Totais de fibra e sódio quando a base tiver |

### Módulo Metas

| Função | Prioridade | Entrada | Saída |
|---|---|---|---|
| Definir meta | MVP | kcal, P, C, G em gramas, tolerância %, data de início | Meta vigente a partir da data; metas antigas mantidas para histórico |
| Ver consistência da meta | MVP | Meta | Aviso se kcal informada diverge da soma 4/4/9 dos macros além de 5% (regra em [07](07-nutricao-e-macros.md)) |
| Calculadora de meta | MVP | Peso, altura, data de nascimento, sexo, atividade, objetivo, ritmo, % de gordura (opcional) | Sugestão de meta com basal, gasto do dia e ajuste; o usuário edita e confirma |
| Metas por dia da semana (treino/descanso) | Depois | Duas metas | Meta aplicada conforme o dia |

### Módulo Receitas, sugestões e preferências

Regras em [08](08-sugestoes-e-preferencias.md); cálculo de receitas em [07](07-nutricao-e-macros.md).

| Função | Prioridade | Entrada | Saída |
|---|---|---|---|
| Cadastrar receita | MVP | Nome, ingredientes com gramas, porções, peso final (opcional), tipos de refeição, preparo, foto (opcional) | Receita com kcal e macros por porção e por 100 g |
| Sugerir receitas por tipo de refeição (deslizar) | MVP | Tipo de refeição, meta vigente, consumo do dia, preferências, histórico de ações | Cartas ordenadas com porção sugerida e motivo |
| Aceitar, recusar, nunca mostrar, desfazer | MVP | Ação na carta | Avaliação salva; lista "Escolhidas de hoje" |
| Registrar receita escolhida | MVP | Receita, porção, refeição | Registro no diário |
| Preferências: gosto, excluir, alergia | MVP | Alimento, ingrediente, grupo ou termo; tipo | Preferência salva; filtros reaplicados |
| Alerta de alergia no registro manual | MVP | Alimento ou receita que casa com alergia | Confirmação antes de salvar |
| Sugerir alimentos para fechar o dia | MVP | Metas, consumo do dia, preferências, histórico | Até 5 sugestões com quantidade e motivo |
| Importar receitas do TheMealDB | Próxima | Busca por nome ou categoria | Receita importada com ingredientes a mapear para a TACO ([12](12-bibliotecas-e-bases-de-dados.md)) |
| Pratos brasileiros com macros nas cartas | MVP | Tabela IBGE/POF 2008-2009 e preparações da TACO (build) | Pratos com valores por 100 g e tipos de refeição ([08](08-sugestoes-e-preferencias.md)) |
| Inspiração de modo de preparo | MVP | afrodite.json (build), ligação automática pelo nome | "Como fazer (inspiração)" no prato; aba "Ideias" com busca de texto |

### Módulo Hábitos

Regras em [13](13-habitos.md).

| Função | Prioridade | Entrada | Saída |
|---|---|---|---|
| Criar, editar, arquivar e excluir hábito | MVP | Nome, tipo, unidade, meta, direção, frequência; modelo opcional (água, sono, passos, dieta registrada, dentro da meta, treino) | Hábito configurado |
| Registrar hábito | MVP | Toque (sim/não) ou valor | Registro do dia; sequência atualizada |
| Preencher água, sono e passos pelo Health Connect | MVP | Abertura do app | Registros importados; água do app escrita no Health Connect |
| Hábitos automáticos (dieta registrada, dentro da meta, treino) | MVP | Dados do app | Registro calculado |
| Ver sequência e calendário | MVP | Hábito, período | Sequência atual, melhor sequência, taxa de cumprimento |
| Lembretes de hábito | Depois | Horário | Notificação |

### Módulo Treino

| Função | Prioridade | Entrada | Saída |
|---|---|---|---|
| Buscar exercício | MVP | Texto, filtro por músculo ou equipamento | Lista do catálogo e próprios |
| Cadastrar exercício próprio | MVP | Nome, tipo, músculos, equipamento | Exercício com origem `usuario` |
| Criar modelo de treino | MVP | Nome, exercícios, séries e repetições alvo | Modelo salvo |
| Registrar sessão | MVP | Modelo (opcional), séries com carga e repetições | Sessão com séries; resumo ao finalizar |
| Ver última execução do exercício | MVP | Exercício | Séries da última sessão |
| Cronômetro de descanso | MVP | Duração padrão por exercício | Contagem e aviso sonoro/vibração quando disponível |
| Cardio simples | Fase 2 | Duração, distância | Série de cardio, total no resumo e no histórico ([09](09-exercicios-e-progresso.md), regra 11) |
| Esportes e atividades por tempo | Fase 2 | Atividade (lista editável), duração, distância opcional, início | Sessão finalizada no histórico e no Health Connect com o tipo do esporte ([09](09-exercicios-e-progresso.md), regra 12) |
| Calculadora de anilhas | Depois | Carga, barra, anilhas disponíveis | Anilhas por lado |
| Progressão automática de carga | Depois | Regra por exercício | Carga sugerida para a próxima sessão |

### Módulo Corpo e progresso

| Função | Prioridade | Entrada | Saída |
|---|---|---|---|
| Registrar peso | MVP | kg, data | Medida |
| Registrar medidas | MVP | Tipo, cm ou %, data | Medida |
| Gráfico de peso com média móvel | MVP | Período | Gráfico e tabela ([09](09-exercicios-e-progresso.md)) |
| Gráfico de aderência à dieta | MVP | Período | Gráfico e tabela (definição em [07](07-nutricao-e-macros.md)) |
| Progressão por exercício e volume semanal | MVP | Exercício, período | Gráfico e tabela ([09](09-exercicios-e-progresso.md)) |
| Recordes pessoais | MVP | Sessão finalizada | Lista de recordes batidos |
| Fotos de progresso | Depois | Imagem | Galeria local cifrada |

### Módulo Health Connect

Regras de troca, tipos de dado e permissões em [02](02-arquitetura.md) e [05](05-seguranca.md).

| Função | Prioridade | Entrada | Saída |
|---|---|---|---|
| Conectar e ver estado | MVP | Toque em "Conectar" | Permissões pedidas por tipo; estado de cada tipo em Ajustes |
| Escrever peso e % de gordura | MVP | Medida salva, editada ou excluída | Registro criado, substituído ou apagado no Health Connect (mesmo `clientRecordId`) |
| Escrever refeição | MVP (desligável) | Refeição salva, editada ou excluída | Registro de nutrição com kcal e macros da refeição |
| Escrever sessão de treino | MVP | Sessão finalizada, editada ou excluída | Registro de exercício `STRENGTH_TRAINING` com início, fim e título |
| Ler peso e % de gordura de outros apps | MVP | Abertura do app | Medidas novas importadas com a origem; descartáveis |
| Ler passos e sono; ler e escrever água | MVP | Abertura do app; registro de água | Registros dos hábitos ([13](13-habitos.md)) |
| Ler treinos de outros apps (relógio) | Depois | Abertura do app | Sessões de cardio importadas |
| Leitura de histórico > 30 dias e em segundo plano | Depois | Permissões extras | Importação completa |

### Módulo Dados e ajustes

| Função | Prioridade | Entrada | Saída |
|---|---|---|---|
| Exportar backup cifrado | MVP | Senha, destino | Arquivo cifrado ([04](04-armazenamento-de-dados.md), [05](05-seguranca.md)) |
| Importar backup | MVP | Arquivo, senha | Dados restaurados ou erro sem alteração |
| Exportar CSV | MVP | Tipo de dado, período | Arquivo CSV |
| Apagar tudo | MVP | Confirmação digitada; opção de apagar também o que o app escreveu no Health Connect | Banco vazio e chave do Keystore apagada |
| Tema claro/escuro | MVP | Escolha | Tema aplicado |
| ~~Lembrete de backup~~ | Fora | — | Recusado pelo usuário em 02/12/2026 |
| Bloqueio do app | Fase 2 | Digital, rosto ou senha do aparelho; ligado em Ajustes | App bloqueado ao abrir e ao voltar depois de 1, 5 ou 15 min fora ([05](05-seguranca.md#autenticação)) |
| Lembretes de registro | Depois | Horários | Notificação |

## Fora de escopo

Itens fora do produto como um todo estão em [01](01-visao-e-product-blueprint.md). Fora desta lista também: sincronização entre aparelhos (app de um único aparelho), planos de treino prontos de terceiros, integração com relógios e qualquer função social.

## Em aberto

- Se o registro rápido de calorias deve contar para a aderência à dieta (suposição: conta).
- Se cardio entra no MVP. Assumido: fica para a próxima fase.

## Fontes

Lista definida a partir do pedido do usuário. Funções inspiradas em projetos existentes estão citadas em [11](11-referencias-open-source.md).
