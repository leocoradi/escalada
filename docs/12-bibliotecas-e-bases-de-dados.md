# 12 · Bibliotecas e bases de dados

## Objetivo

Registrar as bases de alimentos, as bases de exercícios, as fontes de imagens e as bibliotecas de interface candidatas, com licença, forma de acesso, cobertura e limitações. As decisões de uso aparecem em [02](02-arquitetura.md), [07](07-nutricao-e-macros.md) e [09](09-exercicios-e-progresso.md).

## Decisões

| Decisão | Motivo |
|---|---|
| Licença é nota informativa, não critério de bloqueio | Uso estritamente individual, sem distribuição (confirmado pelo usuário em 02/12/2026). Os termos de acesso continuam valendo: limites de API, chave obrigatória, User-Agent, proibição de scraping. |
| TACO como base padrão do MVP | Alimentos brasileiros, PDF distribuído gratuitamente, uso offline. |
| Pratos do app montados com ingredientes da TACO (98, em [`dados/`](../dados/README.md)) como base das cartas; tabela do IBGE/POF 2008-2009 como complemento; afrodite.json só como inspiração | Pedido do usuário (02/12/2026): receitas do dia a dia com macros, sem revisão manual. Com a tabela de medidas caseiras (USDA SR28 + POF/IBGE), 585 receitas do afrodite passaram a ter macros estimados (424 completas, 161 parciais; eram 8 sem a tabela), depois do pedido do usuário de aceitar dados "bons o suficiente" completados pela internet. |
| Open Food Facts para código de barras **no MVP**, com cadastro pelo rótulo quando faltar | Pedido do usuário (02/12/2026); API sem chave e gratuita. FatSecret só tem dados do Brasil no plano pago. |
| USDA FDC como complemento na fase 2 | Boa para alimentos sem equivalente na TACO. |
| free-exercise-db como catálogo de exercícios | JSON pronto para importar, com imagens. |
| Bibliotecas Flutter: drift + sqlite3 cifrado, flutter_secure_storage, health, fl_chart, Riverpod, cryptography | Stack definida em [02](02-arquitetura.md); todas com push recente, exceto `cryptography` (ver tabela). |
| Componentes do Material 3 do próprio Flutter, sem kit de UI extra | Cobrem as telas ([03](03-ux-ui.md)); menos dependência. |
| Ícones: Tabler Icons pelo pacote [`flutter_tabler_icons`](https://pub.dev/packages/flutter_tabler_icons) 1.43.0 (MIT; traz o Tabler v3.19.0 como fonte de ícones, sem dependências) | Pedido do usuário (02/12/2026). Fonte de ícones funciona com `Icon`, tooltip e tema como os ícones do Material, e o build tira da fonte os ícones não usados. O [`tabler_icons_next`](https://pub.dev/packages/tabler_icons_next) (4.7.0, Tabler mais novo) desenha SVG e puxa `flutter_svg` e `mustache_template`; não usado. Tabler Icons em si: MIT, https://github.com/tabler/tabler-icons. |

## Requisitos

### Método

Licenças (informativas) e datas de bibliotecas no GitHub vêm da API de busca do GitHub em 02/12/2026 (`license.spdx_id` e `pushed_at`, que é a data do último push, não necessariamente do último commit na branch principal). Termos de bases de dados vêm das páginas oficiais lidas em 02/12/2026, citadas em cada linha. O que não consegui ler está marcado como **não verificado**.

### Bases de valores nutricionais

| Base | Licença / termos | Acesso | Cobertura | Limitações |
|---|---|---|---|---|
| **TACO** – Tabela Brasileira de Composição de Alimentos, 4ª ed. revisada e ampliada (NEPA/UNICAMP, 2011). Fonte indicada pelo usuário: [PDF no gov.br](https://www.gov.br/agricultura/pt-br/assuntos/inspecao/produtos-vegetal/legislacao-programas-nacionais-e-seguranca-dos-alimentos-1/legislacao/legislacao-vinhos-e-bebidas/tabela-brasileira-de-composicao-de-alimentos_taco_2011.pdf) | "Reprodução parcial ou total permitida, desde que citada a fonte" (texto reproduzido nos metadados da conversão [IgorFZ/taco-br](https://github.com/IgorFZ/taco-br), extraído do PDF; o PDF do gov.br não abriu desta sessão) | PDF oficial; conversão em JSON [IgorFZ/taco-br](https://github.com/IgorFZ/taco-br) (MIT, último push 2026-08-31), que inclui o PDF e scripts para regenerar o JSON | 597 alimentos em 15 grupos, por 100 g de parte comestível; energia (kcal e kJ), proteína, lipídeos, carboidrato (por diferença), fibra, minerais, vitaminas; ácidos graxos em 423 itens; 149 com protocolo de preparo; grupo "Alimentos preparados" com 32 pratos (ex.: feijoada, baião de dois, cuscuz de milho, tapioca com manteiga, estrogonofe de frango, feijão tropeiro, vaca atolada, vatapá, yakisoba) | Edição de 2011; sem industrializados nem código de barras; sem alérgenos. **Base principal do MVP**, importada a partir do JSON e conferida contra o PDF por amostragem ([07](07-nutricao-e-macros.md)) |
| **TBCA** – Tabela Brasileira de Composição de Alimentos (USP/FoRC) | Nota: licença de dados não verificada. O artigo da Agência FAPESP de 30/09/2026 fala em manter "acesso aberto", sem licença de dados explícita. | Consulta pelo site [tbca.net.br](https://www.tbca.net.br/) (não aberto nesta sessão). API pública: não verificado. | Versão 7.3: cerca de 1.800 alimentos in natura e ingredientes; a tabela compila 6.182 alimentos e ingredientes no total, segundo o mesmo artigo. | Forma de download e termos de acesso (ex.: proibição de extração automática do site) precisam ser verificados antes de importar. Mais atual que a TACO; candidata a substituí-la se os termos permitirem. |
| **USDA FoodData Central** | CC0 1.0, domínio público; a USDA pede que a FDC seja citada como fonte ([API Guide](https://fdc.nal.usda.gov/api-guide)). | API REST com chave data.gov obrigatória; limite padrão de 1.000 requisições por hora por IP (excesso bloqueia a chave por 1 h); `DEMO_KEY` com 30 por hora e 50 por dia. Há página de downloads em lote (não lida). | Alimentos dos EUA: genéricos e marcas. | Nomes em inglês; produtos americanos; chave embutida em app cliente fica exposta ([05](05-seguranca.md)). |
| **Open Food Facts** | Banco sob ODbL; conteúdo sob DbCL; imagens sob CC BY-SA 3.0, que podem conter elementos com direitos de terceiros ([guia de licença](https://openfoodfacts.github.io/openfoodfacts-server/api/tutorials/license-be-on-the-legal-side)). Condições: atribuição e compartilhamento pela mesma licença; base combinada também deve ser aberta ([FAQ](https://support.openfoodfacts.org/help/en-gb/12-api-data-reuse/94-are-there-conditions-to-use-the-api)). | API REST sem chave; User-Agent próprio obrigatório; limites por endpoint (valores não verificados nesta sessão). Bibliotecas oficiais: [openfoodfacts-js](https://github.com/openfoodfacts/openfoodfacts-js) (Apache-2.0, 2026-11-30). Dumps completos: não verificado nesta sessão. | Produtos industrializados de vários países, por código de barras; inclui campo de alérgenos preenchido pela comunidade. | Dados colaborativos com qualidade variável; produtos brasileiros podem estar incompletos (inferência); share-alike se a base local for redistribuída. |

### Pratos e receitas brasileiras com macros

Pedido do usuário (02/12/2026): receitas do dia a dia do brasileiro que já tragam macros; o afrodite.json fica só como inspiração, sem revisão manual. Regras de uso em [08](08-sugestoes-e-preferencias.md).

| Base | Licença / termos | Acesso | Cobertura | Limitações |
|---|---|---|---|---|
| **Pratos do app** ([`dados/pratos_app.json`](../dados/pratos_app.json)) | Combinações escritas para o app; valores da TACO (reprodução permitida com citação) | Gerado por script em `dados/scripts/`, já pronto | 98 pratos com ingredientes em gramas, kcal, P, C, G, fibra, sódio, tipos de refeição e alérgenos | Porções escolhidas pelo app; sem fator de cocção (ingredientes já pesados cozidos, exceto macarrão cru); alérgenos por palavra-chave. **Escolhida para as cartas do MVP.** |
| **IBGE – Tabelas de Composição Nutricional dos Alimentos Consumidos no Brasil (POF 2008-2009)**, IBGE, 2011 ([PDF](https://biblioteca.ibge.gov.br/visualizacao/livros/liv50002.pdf)) | Termos de uso não encontrados na parte lida (não verificado); publicação oficial de acesso público | PDF; a publicação diz que o CD-ROM "contém uma planilha complementar" com as tabelas. Forma de obter a planilha hoje: não verificado | Alimentos e preparações como consumidos no Brasil, por 100 g: energia, macronutrientes e fibra (tabela 1), gorduras e açúcar, minerais, vitaminas. Cita pratos registrados pelo nome, como "feijoada, bobó de camarão, baião de dois, vatapá", e completa a TACO com pratos regionais "como feijoada, mocotó, rabada" | Dados de 2008-2009; número de itens não verificado; preparações são pratos prontos (sem lista de ingredientes); valores médios, não da receita de cada casa. **Complemento das cartas do MVP.** |
| **TBCA 7.3** ([tbca.net.br](https://www.tbca.net.br/index.html)) | Página em português, seção "Como Citar" (lida em 02/12/2026): "É estimulada a divulgação de dados, sem fins comerciais, sendo necessário citar a fonte"; "Não é permitida a reprodução total ou parcial do material"; alteração e comercialização proibidas; uso comercial exige contato com os coordenadores | Consulta item a item pelo site; sem download da base nem API. Downloads oferecidos: tabelas complementares em PDF, o "Manual para agregação de dados" (PDF, 2025) e planilhas-modelo de cálculo de preparações (xlsx, não verificadas). Dados POF-TBCA 2018-2019 só para pesquisadores, mediante termo de confidencialidade enviado a tbca.contato@usp.br | Versão 7.2: "more than 5,700 foods, with more than 4,000 preparations", em medidas caseiras | Usar o valor de um prato consultado, citando a fonte, está dentro dos termos; copiar a base em massa para o app é reprodução. **Uso: cadastro manual de pratos pelo usuário com fonte "TBCA"; importação só com autorização.** O guia "Metodologia para cálculo da composição química de preparações a partir de receitas" (2023, e-book) é referência para melhorar o cálculo de receitas de [07](07-nutricao-e-macros.md) com fatores de rendimento e retenção (Depois) |
| **IBGE – Tabelas de composição de alimentos (ENDEF), 4ª ed., 1996** ([PDF](https://biblioteca.ibge.gov.br/visualizacao/livros/liv82261.pdf)) | Não encontrados | PDF | 1.428 alimentos e 235 preparações culinárias, por 100 g | Dados da década de 1970-80; substituída na prática pela tabela POF; não usada |
| **[afrodite.json](https://github.com/adrianosferreira/afrodite.json)** | Sem licença declarada (nota informativa). O JSON foi obtido por web crawler de site não informado; o app só baixa o arquivo do GitHub, não raspa o site de origem | Download único (3,0 MB) | 8.183 receitas em português; último push 2016-08-08 | Análise própria (02/12/2026): 83% sem lista de ingredientes, só 757 com 3+ ingredientes, 2% com rendimento, sem macros, 1.098 nomes repetidos. **Uso: só inspiração (modo de preparo ligado ao prato pelo nome)**. Na fase 1, passo 3, o modo de preparo das 585 receitas calculadas foi copiado para `dados/receitas_afrodite_calculadas.json` e aparece no detalhe da carta com o aviso de texto não revisado ([08](08-sugestoes-e-preferencias.md)) |
| **[TheMealDB](https://themealdb.com/documentation)** | Gratuito "for testing and personal projects" com a chave `1`; termos completos não lidos | API REST | Não informado | Em inglês, sem macros descritos; fase 2 |
| receitasfaceis.github.io | Venda de e-book pago (50 receitas, calorias e proteína por porção, valores "estimativas") | Página de venda | 50 receitas | Não é base aberta; não usada |
| Repositórios de receitas em português no GitHub (busca de 02/12/2026) | — | — | Só projetos pequenos; um com "365 receitas" e macros (renanantonini/hermes-receitas) sem licença e sem dados avaliados | Nenhum recomendado |

### Medidas caseiras (conversão para gramas)

| Base | Licença / termos | Acesso | Cobertura | Uso |
|---|---|---|---|---|
| **IBGE – POF 2008-2009, Tabela de Medidas Referidas para os Alimentos Consumidos no Brasil** (2011; [PDF](https://biblioteca.ibge.gov.br/visualizacao/livros/liv50000.pdf), [banco de dados ZIP](https://ftp.ibge.gov.br/Orcamentos_Familiares/Pesquisa_de_Orcamentos_Familiares_2008_2009/Tabela_de_Medidas_Referidas_para_os_Alimentos_Consumidos_no_Brasil/tabelamedidas_bd.zip)) | Só "© IBGE. 2011" na parte lida; sem texto de termos (não verificado) | Planilha oficial convertida em CSV por [brolesi/taco](https://github.com/brolesi/taco) (código MIT; dados das fontes), 11.801 linhas, 1.119 alimentos | Medidas como consumidas (colher cheia, copo, fatia, unidade); poucos ingredientes culinários (sem farinha de trigo, fermento, leite fluido) | Peso de lata, fatia, pacote; conferência do copo americano. Pesos de embalagem que faltavam foram conferidos em lojas online (02/12/2026); o resto é "estimativa do app", marcada na tabela |
| **USDA SR28** (WEIGHT, FOOD_DES, NUT_DATA; cópia em [maxsu/USDA-SR28](https://github.com/maxsu/USDA-SR28)) | Domínio público | Arquivos ASCII | Pesos por cup/tbsp/tsp e por unidade | Densidade (g/ml) e peso por unidade dos 207 ingredientes da tabela e macros de 89 itens que a TACO não tem |

### Produtos com código de barras (leitor no estilo FatSecret)

| Base | Termos de acesso | Acesso | Dados nutricionais | Limitações |
|---|---|---|---|---|
| **Open Food Facts** | Gratuito; User-Agent próprio obrigatório; limites por endpoint; dados ODbL (nota informativa) | API sem chave; dumps abertos | kcal, proteína, carboidrato, gordura e outros, por 100 g e por porção quando preenchidos | Colaborativa: "mais que 570 000 produtos de 150 países" no total (página do OFF); quantidade de produtos brasileiros e completude dos dados não verificadas. **Escolhida para o MVP**, com cache local e cadastro pelo rótulo quando faltar |
| **FatSecret Platform API** ([edições](https://platform.fatsecret.com/api-editions)) | Basic: grátis, 5.000 chamadas/dia, só dados dos EUA, sem código de barras. Premier Free: grátis para startups, estudantes e ONGs com verificação, com código de barras, mas só dados dos EUA. Premier: pago sob consulta, inclui Brasil (português, região `BR`) | API com OAuth | Completos | Dados brasileiros só no plano pago; para uso pessoal, o custo não compensa (inferência). Não usada; alternativa se o OFF tiver cobertura ruim nos produtos do usuário |
| **Bluesoft Cosmos** | Token pessoal; limites gratuitos não verificados | API REST (cliente não oficial [bluesoft-cosmos-api](https://github.com/matheuscas/bluesoft-cosmos-api)) | Não: retorna descrição, marca, peso, NCM, preço; sem tabela nutricional | Útil só para preencher o nome do produto no cadastro pelo rótulo; Depois |
| **Base local do usuário** | Própria | Cadastro pelo rótulo ao ler um código não encontrado | Os do rótulo | Cresce com o uso; produtos comprados com frequência ficam disponíveis offline |

### Bases de exercícios

| Base | Licença / termos | Acesso | Cobertura | Limitações |
|---|---|---|---|---|
| **[free-exercise-db](https://github.com/yuhonas/free-exercise-db)** | Unlicense (API do GitHub) | Download do repositório ou `dist/exercises.json`; imagens JPG no repositório | "800+" exercícios com força, nível, mecânica, equipamento, músculos primários e secundários, instruções, categoria e imagens (README) | Em inglês. Último push 2026-09-27. **Origem das imagens não informada no README** (o projeto deriva de [exercises.json](https://github.com/wrkout/exercises.json), Unlicense, último push 2025-02-16): verificar antes de exibir. Sem vídeos. |
| **wger** (API pública) | Código AGPL-3.0; dados de exercícios e ingredientes em Creative Commons, licença indicada em cada item (README do wger) | API REST: lista de exercícios e ingredientes pública, sem autenticação ([docs da API](https://wger.readthedocs.io/en/stable/api/api.html)); alguns endpoints com limite (ex.: lista de ingredientes 120/min) | Exercícios com traduções, músculos, equipamentos e imagens enviadas pela comunidade | Licença por item exige guardar autor e licença de cada exercício e imagem; servidor público de terceiros |
| **everkinetic/data** | CC-BY-SA-4.0 (API do GitHub) | Repositório GitHub, último push 2026-01-21 | Conteúdo não avaliado (README mínimo) | Share-alike; cobertura não verificada |
| **ExerciseDB** (RapidAPI e similares) | **Não verificado**: a página de termos é um Notion que não abriu sem JavaScript | API paga/limitada | GIFs de exercícios | API paga ou com cota; termos de acesso não lidos (podem proibir cache ou extração); não usada |
| **MuscleWiki API** | **Não verificado**: existe página de termos (musclewiki.com/api-terms), não lida | API | Vídeos e descrições | Termos de acesso não lidos; não usada |

### Imagens de alimentos e exercícios

| Fonte | Licença / termos | Uso pessoal | Limitações |
|---|---|---|---|
| Open Food Facts (fotos de produtos) | CC BY-SA 3.0, podendo conter marcas e elementos protegidos | Sim, com atribuição | Fotos de embalagem, não de prato |
| [Unsplash](https://unsplash.com/license) | Uso livre, comercial ou não, sem necessidade de crédito; proíbe compilar imagens para replicar um serviço semelhante ou concorrente | Sim | Escolha manual, foto a foto; não serve para cobrir todo o catálogo |
| Wikimedia Commons | Licença varia por arquivo (CC BY, CC BY-SA, domínio público). **Página de reuso não abriu nesta sessão; regra registrada de memória, não verificada.** | Sim, conforme a licença de cada arquivo | Guardar autor e licença de cada imagem |
| Imagens do free-exercise-db | Repositório sob Unlicense; **procedência das fotos não verificada** | Pendente | Ver linha da base acima |
| Fotos próprias | Do usuário | Sim | Trabalho manual |

Decisão para o MVP: sem imagens de alimentos; imagens de exercícios desligadas até a verificação ([09](09-exercicios-e-progresso.md)).

### Bibliotecas Flutter (Android)

Licença é informativa; o critério é manutenção recente.

| Biblioteca | Licença | Último push | Uso | Observação |
|---|---|---|---|---|
| [Flutter](https://github.com/flutter/flutter) | BSD-3-Clause | 2026-12-02 | Framework e Material 3 | — |
| [health](https://github.com/carp-dk/carp-health-flutter) (carp-dk) | MIT | 2026-11-20 | Health Connect | README: Android API 26+, Health Connect exige Android 9+; requer Flutter 3.44+, Dart 3.12+, `compileSdk 37` e AGP 9.1.0+ |
| [drift](https://github.com/simolus3/drift) | MIT | 2026-12-01 | Banco relacional tipado, migrações | Usado pelo Flex |
| [sqlite3.dart](https://github.com/simolus3/sqlite3.dart) | MIT | 2026-12-01 | SQLite nativo; suporte a SQLite3MultipleCiphers ou SQLCipher | Banco cifrado (configuração por hooks, ver README) |
| [flutter_secure_storage](https://github.com/juliansteenbakker/flutter_secure_storage) | BSD-3-Clause | 2026-11-25 | Chave do banco no Keystore | — |
| [cryptography](https://github.com/dint-dev/cryptography) | Apache-2.0 | 2025-11-21 | AES-GCM e PBKDF2 do backup | Push há pouco mais de 12 meses; aceito por ser biblioteca de algoritmos estáveis, mas reavaliar na fase 0 (alternativa: chamar `javax.crypto` via canal de plataforma) |
| [fl_chart](https://github.com/imaNNeo/fl_chart) | MIT | 2026-11-27 | Gráficos | — |
| [Riverpod](https://github.com/rrousselGit/riverpod) | MIT | 2026-11-23 | Estado e injeção de dependência | Alternativa: [bloc](https://github.com/felangel/bloc) (MIT, 2026-12-01) |
| [flutter/packages](https://github.com/flutter/packages) (`local_auth`, `path_provider`) | BSD-3-Clause | 2026-12-02 | Bloqueio do app (fase 2, `local_auth` 3.0.2), caminhos de arquivo | Mantido pelo time do Flutter |
| [plus_plugins](https://github.com/fluttercommunity/plus_plugins) (`share_plus`, `package_info_plus`) | BSD-3-Clause | 2026-11-30 | Exportar backup, versão do app | — |
| [flutter_local_notifications](https://github.com/MaikuB/flutter_local_notifications) | API retornou sem licença (não verificado) | 2026-11-30 | Lembretes (Depois) | — |
| [mobile_scanner](https://github.com/juliansteenbakker/mobile_scanner) | BSD-3-Clause | 2026-12-01 | Código de barras (MVP) | CameraX/ML Kit |
| [google_mlkit_text_recognition](https://github.com/flutter-ml/google_ml_kit_flutter) | MIT (plugin); ML Kit sob os [termos do ML Kit](https://developers.google.com/ml-kit/terms) | 2026-11-13 (1.0.3) | Texto do rótulo por foto (fase 2) | Modelo latino embutido no APK, roda sem rede. Métricas de uso desligadas no manifesto ([05](05-seguranca.md)) |
| [image_picker](https://github.com/flutter/packages/tree/main/packages/image_picker) | BSD-3-Clause | 1.2.4 | Foto do rótulo pela câmera ou pela galeria (fase 2) | Mantido pelo time do Flutter; galeria pelo seletor de fotos do Android, sem permissão de armazenamento |
| [openfoodfacts-dart](https://github.com/openfoodfacts/openfoodfacts-dart) | Apache-2.0 | 2026-11-30 | Cliente da API Open Food Facts (MVP) | Biblioteca oficial. **Não usada** (02/12/2026): o app faz uma só chamada GET, escrita com `dart:io` |
| [Tabler Icons](https://github.com/tabler/tabler-icons) | MIT | 2026-12-01 | Ícones extras, se os Material Icons não bastarem | Opcional |

As bibliotecas web levantadas na primeira versão (Vite, Dexie, uPlot, Chart.js e outras) saíram desta tabela com a troca para Flutter; continuam citadas em [11](11-referencias-open-source.md) quando aparecem nos projetos de referência.

## Fora de escopo

- Bases pagas ou comerciais (Nutritionix, Edamam, FatSecret).
- Bases de outros países além de EUA e Brasil (ex.: BLS alemã, usada pelo OpenNutriTracker).
- Avaliação de segurança das bibliotecas (revisão de cada dependência na build; ver [05](05-seguranca.md)).

## Em aberto

- Pedido de autorização à TBCA para receber os dados em arquivo (uso pessoal); se aceito, as preparações da TBCA completam as cartas de receita.
- Origem das imagens do free-exercise-db (para revisar se mostram o exercício certo).
- Limites numéricos da API do Open Food Facts e disponibilidade de dumps.
- Manutenção da biblioteca `cryptography` (ver tabela).
- Termos de uso completos do TheMealDB (cache local de receitas e imagens) antes da importação na fase 2.
- Como obter hoje a planilha da tabela IBGE/POF 2008-2009 e quantas preparações ela tem.
- Cobertura do Open Food Facts nos produtos que o usuário compra (teste da fase 0).

## Fontes

- USDA FDC API Guide: https://fdc.nal.usda.gov/api-guide (lido em 02/12/2026)
- Open Food Facts, licença: https://openfoodfacts.github.io/openfoodfacts-server/api/tutorials/license-be-on-the-legal-side (lido em 02/12/2026)
- Open Food Facts, condições da API: https://support.openfoodfacts.org/help/en-gb/12-api-data-reuse/94-are-there-conditions-to-use-the-api (lido em 02/12/2026)
- wger, API: https://wger.readthedocs.io/en/stable/api/api.html (lido em 02/12/2026); README: https://github.com/wger-project/wger
- CFN, TACO 4ª edição: https://www.cfn.org.br/index.php/biblioteca/tabela-brasileira-de-composicao-de-alimentos-4a-edicao/ (lido em 02/12/2026)
- Agência FAPESP sobre a TBCA (30/09/2026): https://agencia.fapesp.br/tabela-brasileira-de-composicao-de-alimentos-se-transforma-em-ecossistema-digital-de-pesquisa/59305 (lido em 02/12/2026)
- Unsplash License: https://unsplash.com/license (lido em 02/12/2026)
- IBGE, POF 2008-2009, Tabelas de Composição Nutricional dos Alimentos Consumidos no Brasil (2011): https://biblioteca.ibge.gov.br/visualizacao/livros/liv50002.pdf (lido em parte em 02/12/2026)
- IBGE, Tabelas de composição de alimentos, ENDEF, 1996: https://biblioteca.ibge.gov.br/visualizacao/livros/liv82261.pdf (lido em parte)
- TBCA, páginas com termos: https://www.tbca.net.br/index.html e https://tbca.net.br/indexen.html (lidas em 02/12/2026)
- FatSecret Platform, edições e localização: https://platform.fatsecret.com/api-editions e https://platform.fatsecret.com/docs/guides/localization (lidas em 02/12/2026)
- Open Food Facts, página "discover": https://br.openfoodfacts.org/discover (lida em 02/12/2026)
- TheMealDB, documentação da API: https://themealdb.com/documentation (lida em 02/12/2026)
- Wikimedia Commons, reuso: https://commons.wikimedia.org/wiki/Commons:Reusing_content_outside_Wikimedia (não abriu)
- ExerciseDB, termos: https://exercisedb.notion.site/ExerciseDB-API-Terms-of-Use-226983b728ca8090bf7be79564e4b356 (não abriu sem JavaScript)
- API de busca do GitHub, consultas de 02/12/2026, para licença e `pushed_at` das bibliotecas.
- Plugin `health`, README: https://github.com/carp-dk/carp-health-flutter
- `sqlite3.dart`, README (bancos cifrados): https://github.com/simolus3/sqlite3.dart
