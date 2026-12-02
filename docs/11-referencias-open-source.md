# 11 · Referências open source

## Objetivo

Registrar projetos open source que resolvem problemas parecidos, por área, com licença e atividade verificadas, o que vale aproveitar como ideia e o que evitar. Bases de dados e bibliotecas ficam em [12](12-bibliotecas-e-bases-de-dados.md).

## Decisões

| Decisão | Motivo |
|---|---|
| Código de projetos open source pode ser reaproveitado, inclusive GPL/AGPL | Uso estritamente individual, sem distribuição (confirmado pelo usuário em 02/12/2026); licença fica registrada como nota informativa. |
| Recomendar apenas projetos com push nos últimos 12 meses | Regra do pedido; projeto parado não mostra soluções atuais. |
| Priorizar projetos em Flutter | Stack escolhida em [02](02-arquitetura.md): OpenNutriTracker, Flex, FitBook e wger flutter são as referências de código mais diretas; projetos web (Liftosaur, openCalory) valem pelas ideias de produto. |

## Requisitos

### Método e limites da verificação

- Pesquisa feita em 02/12/2026 pela API de busca do GitHub (`search/repositories`) e leitura do README de cada projeto pelo `raw.githubusercontent.com`.
- **Licença**: campo `license.spdx_id` da API. Quando a API não retornou licença, uso o que o README declara e marco.
- **Atividade**: campo `pushed_at` da API (data do último push em qualquer branch). A data exata do último commit na branch principal **não foi verificada**: a sessão não tinha acesso ao endpoint de commits. Push recente é um bom indicador de atividade, mas não é o mesmo que commit na branch principal.
- **Estrelas**: `stargazers_count` da API na data da pesquisa.
- Stack: campo `language` da API e o README.

### Nutrição e dieta

| Projeto | Licença | Último push | Estrelas | Stack | Aproveitar como ideia | Evitar |
|---|---|---|---|---|---|---|
| [OpenNutriTracker](https://github.com/simonoppowa/OpenNutriTracker) | GPL-3.0 | 2026-12-01 | 3.102 | Dart/Flutter | Diário por refeição com metas por refeição; "quick add" de kcal; exportação JSON/CSV; tela que cita a fonte de cada fórmula; armazenamento local com AES-256 e chave no Keystore/Keychain | Escopo de jejum e água além do necessário |
| [openCalory](https://github.com/NathanP278/openCalory) | MIT | 2026-12-01 | 263 | TypeScript, Next.js | PWA offline-first com Dexie/IndexedDB; tombstones para sincronizar exclusões; proxies para USDA e Open Food Facts; backup JSON completo; copiar refeição de outro dia; layout para uso com o polegar | Dependência de servidor Next.js para as APIs; recursos de IA por foto (fora do escopo); catálogo grande embutido (aumenta o app) |
| [Waistline](https://github.com/davidhealey/waistline) | GPL-3.0 segundo o README (API não retornou SPDX) | 2026-10-21 | 763 | JavaScript, Cordova | Contador de calorias simples, offline, focado em Android | Cordova (base híbrida antiga) |
| [FitBook](https://github.com/brandonp2412/FitBook) | MIT | 2026-12-02 | 185 | Dart/Flutter | Offline-first com código de barras e busca de alimentos | Escopo próprio a avaliar; projeto menor |
| [smooth-app (Open Food Facts)](https://github.com/openfoodfacts/smooth-app) | Apache-2.0 | 2026-12-01 | 1.468 | Dart/Flutter | Fluxo de leitura de código de barras e exibição de produto; uso correto da API do OFF | Escopo muito maior (avaliação de produtos, contribuição) |

### Treino

| Projeto | Licença | Último push | Estrelas | Stack | Aproveitar como ideia | Evitar |
|---|---|---|---|---|---|---|
| [Liftosaur](https://github.com/astashov/liftosaur) | AGPL-3.0 | 2026-12-01 | 794 | TypeScript, Preact, PWA | PWA leve (~200 kB segundo o README); uPlot para gráficos; mostrar o resultado anterior de cada exercício; cronômetro de descanso; calculadora de anilhas; mapa muscular; correlação peso corporal × cargas | Linguagem própria de programação de treinos (Liftoscript), complexa demais para o MVP; back-end AWS |
| [LiftLog](https://github.com/LiamMorrow/LiftLog) | AGPL-3.0 | 2026-12-01 | 619 | TypeScript, React Native/Expo | Dados só no aparelho, sem cadastro; exportação em texto; backup remoto opcional; feed com criptografia ponta a ponta (referência para sincronização cifrada) | App nativo, sem versão web (README) |
| [Flex](https://github.com/brandonp2412/Flex) | MIT | 2026-12-02 | 459 | Dart/Flutter | Offline-first; planos, descanso, gráficos de progresso; esquema versionado com Drift | Sem módulo de dieta |
| [workout-cool](https://github.com/Snouzy/workout-cool) | MIT | 2026-11-24 | 8.724 (consultado na busca "gym tracker") | TypeScript | Catálogo e criação de planos de treino | Plataforma de coaching multiusuário com servidor; maior que o necessário |

### Dieta e treino juntos

| Projeto | Licença | Último push | Estrelas | Stack | Aproveitar como ideia | Evitar |
|---|---|---|---|---|---|---|
| [wger](https://github.com/wger-project/wger) | AGPL-3.0 (código); dados de exercícios e ingredientes em Creative Commons por item (README) | 2026-11-30 | 7.348 | Python/Django | Modelo de dados maduro (rotinas, sessões, medidas, plano alimentar); API REST pública de exercícios; usa Open Food Facts para alimentos | Servidor Django multiusuário; complexidade de hospedagem para um único usuário |
| [wger flutter](https://github.com/wger-project/flutter) | AGPL-3.0 | 2026-12-01 | 1.003 | Dart/Flutter | Telas de registro de treino e de nutrição sobre a API do wger | Depende do servidor wger |
| [lyftr](https://github.com/Cawlumm/lyftr) | MIT | 2026-11-28 | 380 | TypeScript | Treino, nutrição e progresso em um app auto-hospedado | Auto-hospedado com servidor; projeto menor, maturidade não avaliada |

### Projetos encontrados e não recomendados

| Projeto | Motivo |
|---|---|
| [openGym (DuarteSantos8)](https://github.com/DuarteSantos8/openGym) | Sinais inconsistentes: 25.152 estrelas para um repositório criado em 2026-07-18, e cópia com a mesma descrição em outro usuário (RobbertSC/openGym). Não avaliado além disso. |
| [exercemus/exercises](https://github.com/exercemus/exercises) | Último push em 2025-07-31, mais de 12 meses antes da pesquisa. |
| Projetos com menos de 50 estrelas e sem histórico (ex.: OpenCalorieTracker, bissbilanz, MacroMax) | Novos demais para servir de referência; licença de alguns retornou `NOASSERTION`. |

## Fora de escopo

- Avaliação de qualidade de código, segurança ou testes dos projetos.
- Apps comerciais fechados (MyFitnessPal, Hevy e similares): não são open source.
- Projetos em outras plataformas (watchOS, Garmin) e ferramentas auxiliares (ex.: exportadores do Liftosaur para Garmin).

## Em aberto

- Data do último commit na branch principal de cada projeto: não verificada (ver Método).
- Qual dos apps Flutter usar como base de estudo para Health Connect: OpenNutriTracker e wger flutter têm integração de saúde? Não verificado nesta pesquisa.

## Fontes

- API de busca do GitHub, consultas de 02/12/2026 (licença, `pushed_at`, estrelas, linguagem).
- READMEs lidos em 02/12/2026: wger, OpenNutriTracker, openCalory, Waistline, Liftosaur, LiftLog, Flex, free-exercise-db, workout-cool (links na tabela).
