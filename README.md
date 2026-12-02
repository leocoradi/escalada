# Escalada

App pessoal de saúde para Android: dieta com macros, receitas, treino de força, hábitos e progresso corporal, integrado ao Health Connect. Feito em Flutter para um único usuário e um único aparelho, instalado direto pelo APK, sem servidor, sem conta e sem coleta de dados.

## Estado

Fase 0 do [roadmap](docs/10-roadmap.md), validação técnica. O app tem uma tela de peso que exercita as três partes de maior risco:

| Parte | Onde | Teste |
|---|---|---|
| Banco SQLite cifrado (SQLite3MultipleCiphers via drift), chave de 256 bits no Android Keystore | [`lib/dados/`](lib/dados) | Repositório em [`test/pesos_e_backup_test.dart`](test/pesos_e_backup_test.dart); a cifra em si só roda no aparelho |
| Peso gravado, editado, excluído e importado no Health Connect sem duplicar | [`lib/saude/health_connect.dart`](lib/saude/health_connect.dart) | Regra de importação testada; troca real só no aparelho |
| Backup cifrado com senha (AES-256-GCM, PBKDF2-SHA-256 com 600 mil iterações) | [`lib/backup/`](lib/backup) | [`test/formato_backup_test.dart`](test/formato_backup_test.dart) e restauração completa |

Falta na fase 0: importação do free-exercise-db, leitura de código de barras com Open Food Facts em 20 produtos, conferência de 20 alimentos contra o PDF da TACO e o roteiro de teste no aparelho ([docs/15](docs/15-build-e-assinatura.md#5-roteiro-de-teste-da-fase-0-no-aparelho)).

## Como gerar e instalar o APK

O workflow [`APK`](.github/workflows/apk.yml) roda análise, testes e gera o APK a cada push e pull request; o arquivo fica nos artefatos da execução. A chave de assinatura entra como segredo do repositório. Passo a passo em [docs/15-build-e-assinatura.md](docs/15-build-e-assinatura.md).

## Estrutura

```
lib/
  main.dart            abre o banco cifrado e o app
  tema.dart            tema claro e escuro da marca (Material 3)
  dados/               banco (drift), chave do banco, repositório de peso
  saude/               serviço do Health Connect
  backup/              formato do arquivo cifrado e exportação/restauração
  telas/               telas
  util/                UUID, datas e números em português
test/                  testes de unidade
android/               projeto Android (manifesto, ícone, assinatura)
assets/fonts/          Inter e Cinzel (SIL Open Font License), embutidas
docs/                  planejamento (01 a 13) e diretrizes (14, 15)
dados/                 base de alimentos, pratos e receitas pronta para importar
brand/                 ícone, logotipo e manual da marca
.github/workflows/     build do APK
```

## Documentação

- [docs/README.md](docs/README.md): índice do planejamento, decisões do usuário e decisões técnicas.
- [docs/14-diretrizes-de-codigo-e-design.md](docs/14-diretrizes-de-codigo-e-design.md): como o código é escrito (método ponytail) e como a interface segue Material 3 com a marca, com o que foi traduzido de cada referência de design e o que não se aplica.
- [docs/15-build-e-assinatura.md](docs/15-build-e-assinatura.md): chave, segredos, instalação e roteiro de teste no aparelho.
- [dados/README.md](dados/README.md): origem e regras da base de alimentos.
- [brand/final/LEIA-ME.md](brand/final/LEIA-ME.md) e [brand/manual/manual-da-marca.html](brand/manual/manual-da-marca.html): marca.

## Desenvolvimento

Flutter 3.50.1 (Dart 3.14).

```sh
flutter pub get
dart run build_runner build   # depois de mudar tabelas em lib/dados/banco.dart
flutter analyze
flutter test
```

O código gerado do drift (`*.g.dart`) fica no repositório; o workflow falha se ele estiver desatualizado.

## Licenças de terceiros

- TACO 4ª ed. (NEPA/UNICAMP, 2011): reprodução permitida com citação da fonte.
- Fontes Inter e Cinzel: SIL Open Font License ([`assets/fonts/`](assets/fonts)).
- Ícone: imagem gerada pelo usuário; ver [brand/final/LEIA-ME.md](brand/final/LEIA-ME.md).
