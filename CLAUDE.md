# Instruções para agentes de código

App Flutter (só Android) de uso pessoal. Leia antes de mudar código:

- [docs/14-diretrizes-de-codigo-e-design.md](docs/14-diretrizes-de-codigo-e-design.md): método ponytail (menor mudança completa, sem dependência para poucas linhas, teste em lógica não trivial, `// shortcut:` em atalho) e regras de interface (Material 3, tema em `lib/tema.dart`, sem hex nem `fontSize` nas telas).
- [docs/02-arquitetura.md](docs/02-arquitetura.md) e [docs/04-armazenamento-de-dados.md](docs/04-armazenamento-de-dados.md): camadas e esquema. Toda escrita passa pelos repositórios em `lib/dados/`; só `lib/saude/` fala com o Health Connect.
- [docs/10-roadmap.md](docs/10-roadmap.md): fase atual e critérios.

Regras fixas:

- Texto, nomes de domínio, comentários e documentação em português do Brasil.
- Mudou tabela do drift: aumente `schemaVersion`, escreva a migração com teste e rode `dart run build_runner build`. O `*.g.dart` vai no commit.
- Antes do PR: `flutter analyze` e `flutter test` sem erro. Atualize o README e o doc dono do assunto quando o comportamento mudar.
- Nunca: commitar chave de assinatura ou `android/key.properties`, registrar conteúdo do diário em log, mandar dado do usuário para a rede, desligar a verificação de cifra em `Banco.cifrado`.
- O ambiente de nuvem não baixa o Android SDK: o APK sai pelo workflow `.github/workflows/apk.yml`.
