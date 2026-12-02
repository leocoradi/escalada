# Escalada · documentação

Planejamento do **Escalada**, app de saúde para Android, de uso individual, que reúne dieta, receitas, treino, hábitos saudáveis e progresso corporal, integrado ao Health Connect. O código do app está na raiz do repositório ([README](../README.md)); esta pasta tem o planejamento (01 a 13), as diretrizes de implementação (14 e 15) e as capturas de tela do README ([`capturas/`](capturas), geradas por [`tool/capturas/`](../tool/capturas)).

Cada documento segue a mesma estrutura: Objetivo, Decisões (com motivo), Requisitos, Fora de escopo, Em aberto, Fontes. Cada assunto tem um único dono, indicado abaixo; os outros arquivos apenas referenciam.

## Índice e status

Status possíveis: **Rascunho** (escrito, aguardando revisão do usuário), **Revisado**, **Aprovado**.

| # | Documento | Dono de | Status |
|---|---|---|---|
| 01 | [Visão e product blueprint](01-visao-e-product-blueprint.md) | Problema, usuário, escopo do MVP, métricas, critérios de aceite | Rascunho v2 |
| 02 | [Arquitetura](02-arquitetura.md) | Componentes, escolha Flutter Android, offline, Health Connect, distribuição, integrações | Rascunho v2 |
| 03 | [UX e UI](03-ux-ui.md) | Navegação (visão geral + abas), fluxos, wireframes, uso com uma mão, acessibilidade | Rascunho v2 |
| 04 | [Armazenamento de dados](04-armazenamento-de-dados.md) | Entidades, esquema, onde cada dado fica, backup, exportação, migrações | Rascunho v2 |
| 05 | [Segurança](05-seguranca.md) | Ameaças, autenticação, criptografia, segredos, privacidade, pilar CIA mais fraco | Rascunho v2 |
| 06 | [Funcionalidades](06-funcionalidades.md) | Lista de funções por módulo, prioridade, entrada e saída | Rascunho v2 |
| 07 | [Nutrição e macros](07-nutricao-e-macros.md) | Cálculo de kcal, macros e receitas, metas, unidades, aderência, casos de borda | Rascunho v2 |
| 08 | [Sugestões, receitas e preferências](08-sugestoes-e-preferencias.md) | Gosto, exclusão e alergia; receitas por refeição com deslizar; sugestões para fechar o dia | Rascunho v2 |
| 09 | [Exercícios e progresso](09-exercicios-e-progresso.md) | Catálogo, séries, métricas de treino e corpo, gráficos | Rascunho v2 |
| 10 | [Roadmap](10-roadmap.md) | Fases e critérios para avançar | Rascunho v2 |
| 11 | [Referências open source](11-referencias-open-source.md) | Projetos parecidos e atividade | Rascunho v2 (pesquisa de 02/12/2026) |
| 12 | [Bibliotecas e bases de dados](12-bibliotecas-e-bases-de-dados.md) | Bases de alimentos, receitas e exercícios, imagens, bibliotecas Flutter | Rascunho v2 (pesquisa de 02/12/2026) |
| 13 | [Hábitos saudáveis](13-habitos.md) | Tipos de hábito, metas, registro, sequência, exibição | Rascunho v1 |
| 14 | [Diretrizes de código e design](14-diretrizes-de-codigo-e-design.md) | Método de programação (ponytail) e regras de interface traduzidas para Flutter | Rascunho v1 |
| 15 | [Build, assinatura e instalação](15-build-e-assinatura.md) | Chave, GitHub Actions, instalação do APK, roteiro de teste da fase 0 | Rascunho v1 |

## Decisões do usuário (02/12/2026)

- Um único aparelho, **Android**; sem sincronização entre aparelhos.
- Integração com o **Health Connect** desde o MVP, mesmo sem relógio ou balança por enquanto.
- Uso individual: licenças são informativas; termos de acesso (limites de API, chaves, proibição de scraping) continuam valendo.
- Tela inicial de visão geral e uma aba por setor; na alimentação, aba de receitas por tipo de refeição com deslizar para aceitar ou recusar, que exige meta diária de kcal e macros.
- Exclusão de alimentos e ingredientes por gosto e alergia (alergia é bloqueio rígido).
- App de saúde completo, com hábitos totalmente configuráveis; água, sono e passos como modelos prontos opcionais.
- Nome do app: **Escalada**.
- Repositório do código: github.com/leocoradi/escalada, com planejamento, dados e marca juntos; código segue o método ponytail e a aparência segue impeccable, taste-skill e modern-web-guidance traduzidos para Flutter ([14](14-diretrizes-de-codigo-e-design.md)).

## Decisões técnicas principais

- Flutter, só Android, APK assinado instalado direto; sem servidor e sem conta ([02](02-arquitetura.md)).
- Banco SQLite cifrado (drift + sqlite3), chave no Android Keystore; backup cifrado com senha ([04](04-armazenamento-de-dados.md), [05](05-seguranca.md)).
- TACO como base de alimentos; 98 pratos do dia a dia montados com ingredientes da TACO e macros calculados, prontos em [`../dados/`](../dados/README.md), com a tabela do IBGE/POF 2008-2009 como complemento; afrodite.json só como inspiração de modo de preparo; leitor de código de barras com Open Food Facts no MVP; USDA e TheMealDB na fase 2 ([12](12-bibliotecas-e-bases-de-dados.md)).
- free-exercise-db como catálogo de exercícios ([09](09-exercicios-e-progresso.md)).
- Metas manuais; sugestões e receitas por regras, sem IA ([07](07-nutricao-e-macros.md), [08](08-sugestoes-e-preferencias.md)).

## Convenções

- "Não verificado" marca licença, data, número ou regra que não consegui confirmar em fonte primária.
- "Suposição" e "inferência" marcam o que não veio de fonte.
- Datas de atividade de repositórios são o último push informado pela API do GitHub, não a data do último commit na branch principal (ver método em [11](11-referencias-open-source.md)).
