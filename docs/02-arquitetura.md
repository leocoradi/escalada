# 02 · Arquitetura

## Objetivo

Definir os componentes do app, a forma de entrega (PWA, nativo ou híbrido), o funcionamento offline, a integração com o Health Connect e as integrações com bases externas. O esquema de dados fica em [04](04-armazenamento-de-dados.md); os controles de segurança, em [05](05-seguranca.md).

## Decisões

### Contexto confirmado pelo usuário (02/12/2026)

- Plataforma: **Android**, um único aparelho.
- Integração com o **Health Connect** desde o MVP, mesmo sem relógio ou balança digital no momento.
- Uso estritamente individual: licenças de bases e bibliotecas não bloqueiam escolhas; termos de acesso (limites de API, User-Agent, proibição de scraping) continuam valendo.

### Forma de entrega: Flutter para Android, instalado pelo APK

| Critério | PWA | Nativo (Kotlin) | Híbrido (Flutter) |
|---|---|---|---|
| Health Connect | Não disponível | Sim, API oficial | Sim, pelo plugin `health` |
| Instalar no Android de um único usuário | Pelo navegador | APK assinado, sem loja | APK assinado, sem loja |
| Funcionar offline | Sim | Sim | Sim |
| Banco local com criptografia | Sem cifra própria simples | SQLCipher/SQLite com chave no Keystore | Igual ao nativo, via `sqlite3` + drift |
| Câmera para código de barras (MVP) | Biblioteca JS | CameraX / ML Kit | Plugin `mobile_scanner` |
| Esforço para um único dev | Menor | Maior (Kotlin + Compose) | Médio; uma linguagem (Dart) |
| Referências open source com o mesmo stack | Liftosaur, openCalory | — | OpenNutriTracker, Flex, FitBook, wger flutter ([11](11-referencias-open-source.md)) |

Decisão: **Flutter, só Android, distribuído como APK assinado e instalado direto no aparelho (sem Play Store)**. Motivo: o Health Connect exclui a PWA; entre nativo e Flutter, o Flutter tem plugin mantido para Health Connect, banco cifrado e gráficos, e vários apps de referência com o mesmo stack. Kotlin daria acesso mais direto ao Health Connect, mas com mais código para o mesmo resultado.

Versão mínima: o Health Connect exige Android 9 (API 28) ou superior; vem embutido no Android 14+ e, do 9 ao 13, depende do app Health Connect da Play Store (README do plugin `health`). O app usa `minSdk 28`.

### Stack

| Camada | Escolha | Motivo |
|---|---|---|
| Linguagem e UI | Dart + Flutter (Material 3) | Um código; componentes acessíveis com TalkBack via `Semantics`. |
| Estado | Riverpod | Ativo; injeção simples dos repositórios. Alternativa: bloc. |
| Banco local | drift sobre `sqlite3` com SQLite3MultipleCiphers ou SQLCipher | Migrações tipadas; o `sqlite3.dart` documenta suporte a banco cifrado em plataformas nativas. Flex usa drift. |
| Chave do banco | `flutter_secure_storage` (Android Keystore) | A chave nunca fica em arquivo. |
| Health Connect | `health` (carp-dk/carp-health-flutter) | Leitura, escrita, permissões e `clientRecordId` para evitar duplicatas. |
| Gráficos | fl_chart | Ativo e usado em apps Flutter de referência. |
| Criptografia do backup | `cryptography` (AES-GCM, PBKDF2) | Último push em 2025-11-21; ver ressalva de atividade em [12](12-bibliotecas-e-bases-de-dados.md). |
| Arquivos e compartilhamento do backup | `share_plus` / seletor de arquivos do sistema | Mantido pela Flutter Community (plus_plugins). |

Licenças e datas em [12](12-bibliotecas-e-bases-de-dados.md).

### Componentes

```mermaid
flowchart TB
  subgraph App["App Flutter (Android)"]
    UI["Telas<br/>Início, Alimentação, Treino, Hábitos, Progresso, Ajustes"]
    DOM["Regras de domínio<br/>nutrição (07), receitas e sugestões (08),<br/>progresso (09), hábitos (13)"]
    REPO["Repositórios + migrações (drift)"]
    HCS["Serviço Health Connect<br/>permissões, leitura, escrita"]
    BKP["Backup cifrado<br/>AES-GCM + PBKDF2"]
    UI --> DOM --> REPO
    UI --> BKP --> REPO
    REPO <--> HCS
  end
  DB[("SQLite cifrado<br/>dados do usuário")]
  CAT[("Catálogos no pacote<br/>TACO, exercícios")]
  KS["Android Keystore<br/>chave do banco"]
  HC["Health Connect<br/>(sistema Android)"]
  ARQ["Arquivo de backup<br/>(pasta escolhida pelo usuário)"]
  REPO --> DB
  REPO --> CAT
  DB -. chave .- KS
  HCS <--> HC
  BKP <--> ARQ
  subgraph Externo["Online, sob demanda"]
    OFF["Open Food Facts API"]
    FDC["USDA FoodData Central API"]
  end
  REPO -. "consulta sob demanda,<br/>resultado salvo localmente" .-> OFF
  REPO -. idem .-> FDC
```

- **Regras de domínio**: Dart puro, sem acesso a banco, rede ou Health Connect. Testadas com testes unitários.
- **Repositórios**: única porta para o banco; aplicam migrações.
- **Serviço Health Connect**: único componente que fala com o Health Connect; converte registros do app em registros do Health Connect e vice-versa.
- **Catálogos**: arquivos JSON versionados dentro do APK, importados para o banco na primeira execução e a cada nova versão de catálogo.

### Integração com o Health Connect

O app continua sendo a fonte principal dos dados; o Health Connect é um canal de troca com outros apps e aparelhos.

| Dado | Direção no MVP | Tipo no plugin `health` (Android) | Observação |
|---|---|---|---|
| Peso | Escrever e ler | `WEIGHT` (kg) | Leitura traz peso de balança ou de outro app quando existir. |
| Percentual de gordura | Escrever e ler | `BODY_FAT_PERCENTAGE` | — |
| Refeições (kcal e macros) | Escrever | `NUTRITION` (`writeMeal`) | Um registro por refeição. |
| Sessões de treino | Escrever | `WORKOUT` com `STRENGTH_TRAINING`; sessão só de uma atividade do app vai com o tipo dela (judô `MARTIAL_ARTS`, natação `SWIMMING_POOL`, tênis `TENNIS`...); o resto, `OTHER` | Só resumo (início, fim, título). Séries, cargas, repetições e a distância do cardio ficam no app (gravar distância exigiria a permissão `WRITE_DISTANCE`; calorias, `WRITE_TOTAL_CALORIES_BURNED`). |
| Água | Escrever e ler | `WATER` (litros) | Hábito de água ([13](13-habitos.md)). |
| Sono | Ler | `SLEEP_SESSION` | Hábito de sono; depende de outro app gravar sono. |
| Passos | Ler | `STEPS` | Hábito de passos; depende de algum app do celular ou relógio gravar passos. |
| Medidas (cintura etc.) | Não | — | O plugin marca `WAIST_CIRCUMFERENCE` só para iOS; medidas ficam só no app. |

Regras:
1. Toda escrita usa `clientRecordId` = UUID do registro no app e `clientRecordVersion` = versão do registro, para que edições substituam o registro em vez de duplicar. Exclusão no app apaga o registro no Health Connect por `clientRecordId`.
2. Leitura ignora registros cuja origem é o próprio app.
3. Leitura importada vira registro do app com `origem = 'health_connect'` e o identificador do Health Connect, para não importar duas vezes ([04](04-armazenamento-de-dados.md)). O que o próprio app gravou é reconhecido pelo pacote de origem, que o plugin `health` 14 entrega em `sourceName` (o `sourceId` vem vazio no Android). Até a correção de 05/12/2026 o app comparava o `sourceId` e importava de volta o próprio peso, % de gordura e água; a troca completa exclui essas cópias (`apagarReimportados`).
4. A troca com o Health Connect roda ao abrir o app e ao salvar um registro, em primeiro plano. Sem leitura em segundo plano no MVP.
5. Por padrão, o Health Connect limita a leitura a 30 dias antes da concessão da permissão; histórico mais antigo exige `READ_HEALTH_DATA_HISTORY` (README do plugin). O MVP não pede essa permissão: o usuário ainda não tem dados de outros apps.
6. Permissão negada ou Health Connect indisponível não bloqueia nada: o app funciona igual, e Ajustes mostra o estado da integração. Sem Health Connect (indisponível ou por instalar), a tela dele lista o que seria trocado e diz como ativar: no Android 14 ou mais novo ele vem no sistema, no 13 ou anterior é app da Play Store (revisão de UX, B3).

#### Como está no app (fase 1, passo 5)

- Código em [`lib/saude/health_connect.dart`](../lib/saude/health_connect.dart); testes do que roda sem aparelho em `test/health_connect_test.dart`.
- Fila de envio: a tabela `vinculo_hc`. Cada repositório marca o registro como pendente ao salvar, editar ou excluir (`Banco.marcarPendenteHc`): peso; refeição (cada mudança nos itens sobe a `versao` da refeição, que vira o `clientRecordVersion`); sessão de treino ao finalizar; registro de água em ml do hábito com modelo "água".
- Quando roda (regra 4): troca completa ao abrir e ao voltar ao app (envia pendentes e com erro, importa); envio só dos pendentes logo depois de qualquer mudança na fila. Registro com erro só volta na troca completa, para um erro não disparar outro envio em seguida. Uma troca por vez, em fila.
- Permissão por tipo: cada tipo só é trocado com a permissão dele. Ajustes > Health Connect mostra cada tipo, pede as permissões, desliga o envio de refeições (doc 06) e roda a troca na hora.
- Refeição: um registro de nutrição por refeição do diário, com kcal e macros somados, no horário da refeição, nome "Almoço" etc. Refeição esvaziada é apagada no Health Connect.
- Treino: sessão finalizada vira exercício com início, fim e o nome do treino. Tipo por `tipoTreinoHc` (`lib/dominio/treino.dart`): com série de força, `STRENGTH_TRAINING`; só por tempo e de uma única atividade do app, o tipo dela; senão `OTHER`. Sessão excluída do histórico é apagada no Health Connect.
- Leitura para os hábitos ([13](13-habitos.md)): só com um hábito ativo do modelo (água, sono, passos); sem ele, nada é lido. Água e sono de outros apps entram uma vez cada (vínculo `importado`). Passos: total do dia, regravado no mesmo registro a cada troca; relê do último dia lido até hoje, no máximo 30 dias.
- % de gordura (passo 6): mesma regra do peso. Medida do app vai com `clientRecordId` = id; a de outro app entra uma vez, dentro da faixa de 2 a 75 %. Circunferências (cintura, braço etc.) ficam só no app ([04](04-armazenamento-de-dados.md), fora de escopo).

### Funcionamento offline

Todas as funções do MVP funcionam sem rede: banco local, catálogos no APK e Health Connect (local ao aparelho). Rede só é usada na consulta de código de barras ao Open Food Facts (MVP) e, na fase 2, para Open Food Facts e USDA.

### Sincronização entre aparelhos

**Não há.** O app roda em um único aparelho (confirmado em 02/12/2026). Troca de celular é feita por backup cifrado ([04](04-armazenamento-de-dados.md), [05](05-seguranca.md)). Os registros carregam `atualizado_em`, `excluido_em` e `versao` para desfazer, importar backup e escrever no Health Connect sem duplicatas.

### Distribuição e atualização

- Build de release assinada com chave própria; o APK é copiado para o celular e instalado com a permissão "instalar apps desconhecidos" concedida só ao app usado para abrir o arquivo.
- Atualizações exigem a **mesma chave de assinatura**. Perder a chave obriga a desinstalar o app, o que apaga o banco; por isso a chave tem cópia de segurança e o backup é feito antes de cada atualização ([05](05-seguranca.md)).

### Integrações com bases externas

| Base | Fase | Forma | Observação |
|---|---|---|---|
| TACO | MVP | JSON no APK | Uso pessoal; nota de licença em [12](12-bibliotecas-e-bases-de-dados.md). |
| free-exercise-db | MVP | JSON no APK | Nomes em inglês. |
| IBGE/POF 2008-2009 (preparações) | MVP | Planilha da publicação importada no build | Pratos brasileiros com macros por 100 g ([08](08-sugestoes-e-preferencias.md)). |
| afrodite.json | MVP | JSON processado no build | Só texto de inspiração; sem macros. |
| Open Food Facts | MVP | API v2 por código de barras, com o `HttpClient` do Dart (`lib/externo/open_food_facts.dart`); o `openfoodfacts-dart` ficou de fora por ser grande para uma única chamada | Exige User-Agent próprio; limites por endpoint. Produto consultado fica salvo localmente. |
| USDA FoodData Central | Fase 2 | API com chave data.gov | Limite de 1.000 requisições por hora por IP. |

Nenhuma consulta externa envia dado do diário; só o termo de busca ou o código de barras.

## Requisitos

1. Todas as funções do MVP funcionam em modo avião.
2. Toda leitura e escrita de dados passa pelos repositórios; toda troca com o Health Connect passa pelo serviço Health Connect.
3. Regras de domínio não acessam banco, rede nem Health Connect.
4. Catálogos têm versão própria e podem ser atualizados sem apagar alimentos ou exercícios criados pelo usuário.
5. Cada registro do usuário tem `id` (UUID), `criado_em`, `atualizado_em`, `excluido_em` (opcional) e `versao` (inteiro).
6. Escrever o mesmo registro duas vezes no Health Connect não gera duplicata (teste no aparelho).
7. Chamadas externas têm tempo limite de 10 s, até 2 novas tentativas com espera crescente, e falham sem bloquear o registro manual.
8. `minSdk 28`; o app verifica a disponibilidade do Health Connect e, no Android 9 a 13, orienta a instalação do app Health Connect.

## Fora de escopo

- Servidor próprio, conta de usuário e sincronização entre aparelhos.
- iOS e Apple Health.
- Publicação na Play Store.
- Leitura em segundo plano do Health Connect e histórico anterior a 30 dias.
- Versão web ou desktop.

## Em aberto

- Versão do Android do aparelho do usuário: define se o Health Connect já vem no sistema (14+) ou precisa do app da Play Store (9 a 13).
- Escolha entre SQLite3MultipleCiphers e SQLCipher para o banco cifrado: testar na fase 0 o tamanho do APK e o desempenho.
- Se as refeições devem ir para o Health Connect por padrão (assumido: sim, com opção de desligar em Ajustes).

## Fontes

- Plugin `health`, README (plataformas, versão mínima, tipos de dados Android, `clientRecordId`, limite de 30 dias, leitura em segundo plano): https://github.com/carp-dk/carp-health-flutter
- `sqlite3.dart`, README (suporte a SQLite3MultipleCiphers e SQLCipher): https://github.com/simolus3/sqlite3.dart
- drift: https://github.com/simolus3/drift
- Flex (Flutter + drift, offline-first): https://github.com/brandonp2412/Flex
- USDA FoodData Central API Guide: https://fdc.nal.usda.gov/api-guide
- Open Food Facts, condições de uso da API: https://support.openfoodfacts.org/help/en-gb/12-api-data-reuse/94-are-there-conditions-to-use-the-api
- Licenças das bibliotecas: [12](12-bibliotecas-e-bases-de-dados.md).
