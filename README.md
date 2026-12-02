# Escalada

App pessoal de saúde para Android: dieta com macros, receitas, treino de força, hábitos e progresso corporal, integrado ao Health Connect. Feito em Flutter para um único usuário e um único aparelho, instalado direto pelo APK, sem servidor, sem conta e sem coleta de dados.

## Estado

Fase 1 do [roadmap](docs/10-roadmap.md), passos 1 a 5 de 6 (metas, diário e Início; treino; preferências e receitas; hábitos; Health Connect completo). O app abre no Início, com as barras de calorias e macros do dia contra a meta; a aba Alimentação tem o diário (busca na TACO, favoritos, recentes, código de barras, cadastro pelo rótulo, alimento próprio, porções, registro rápido, copiar refeição e desfazer); a meta pode ser calculada pelos dados do corpo, com as fórmulas e fontes em [docs/07](docs/07-nutricao-e-macros.md#cálculo-da-meta); a aba Treino tem o catálogo de 876 exercícios do free-exercise-db (renomear, ocultar, criar próprio), modelos, sessão com a última execução como referência, cronômetro de descanso e resumo com volume e recordes ([docs/09](docs/09-exercicios-e-progresso.md)); a aba Alimentação tem também Receitas: cartas por refeição com a porção calculada pelo que falta da meta, deslizar para "Quero" ou "Agora não", escolhidas do dia, cadastro de receita própria e preferências de gosto, exclusão e alergia ([docs/08](docs/08-sugestoes-e-preferencias.md#como-está-no-app-fase-1-passo-3)); o Início sugere alimentos para fechar o dia; a aba Hábitos cria hábitos do zero ou por modelo (água, sono, passos e os automáticos dieta registrada, dentro da meta e treino), com registro rápido no Início, sequência, semana em pontos e calendário do mês ([docs/13](docs/13-habitos.md#como-está-no-app-fase-1-passo-4)); o Health Connect recebe peso, refeições, treinos e água, e devolve peso, água, passos e sono, com o estado de cada tipo em Ajustes ([docs/02](docs/02-arquitetura.md#como-está-no-app-fase-1-passo-5)); a aba Progresso tem o peso, o backup e a atualização do app. Gráficos de Progresso vêm no próximo passo.

Partes do app e onde são testadas:

| Parte | Onde | Teste |
|---|---|---|
| Banco SQLite cifrado (SQLite3MultipleCiphers via drift), chave de 256 bits no Android Keystore | [`lib/dados/`](lib/dados) | Repositório em [`test/pesos_e_backup_test.dart`](test/pesos_e_backup_test.dart); a cifra em si só roda no aparelho |
| Health Connect: peso, refeições, treinos e água gravados sem duplicar; peso, água, passos e sono importados | [`lib/saude/health_connect.dart`](lib/saude/health_connect.dart), [`lib/telas/health_connect_tela.dart`](lib/telas/health_connect_tela.dart) | [`test/health_connect_test.dart`](test/health_connect_test.dart) (fila de envio e conversões); troca real só no aparelho ([docs/15](docs/15-build-e-assinatura.md)) |
| Backup cifrado com senha (AES-256-GCM, PBKDF2-SHA-256 com 600 mil iterações) | [`lib/backup/`](lib/backup) | [`test/formato_backup_test.dart`](test/formato_backup_test.dart) e restauração completa |
| Leitura de código de barras com Open Food Facts, produto salvo para uso sem rede | [`lib/externo/`](lib/externo), [`lib/telas/codigo_barras_tela.dart`](lib/telas/codigo_barras_tela.dart) | [`test/open_food_facts_test.dart`](test/open_food_facts_test.dart) |
| Atualização do app pelas releases do GitHub | [`lib/atualizacao/`](lib/atualizacao), `MainActivity.kt` | [`test/atualizador_test.dart`](test/atualizador_test.dart) |
| Diário, metas e catálogo TACO importado do APK | [`lib/dados/`](lib/dados), [`lib/telas/`](lib/telas) | [`test/diario_test.dart`](test/diario_test.dart), [`test/diario_tela_test.dart`](test/diario_tela_test.dart), [`test/migracoes_test.dart`](test/migracoes_test.dart) |
| Cálculo da meta (Mifflin-St Jeor, Cunningham, FAO/WHO/UNU, ISSN) | [`lib/dominio/calculo_meta.dart`](lib/dominio/calculo_meta.dart) | [`test/calculo_meta_test.dart`](test/calculo_meta_test.dart) |
| Catálogo de exercícios (free-exercise-db) em JSON versionado | [`dados/exercicios.json`](dados/exercicios.json) | [`dados/scripts/test_importar_exercicios.py`](dados/scripts/test_importar_exercicios.py) |
| Receitas e preferências: 683 receitas do catálogo, cartas, porção, pontuação, registro no diário, sugestões para fechar o dia e backup | [`lib/dados/receitas.dart`](lib/dados/receitas.dart), [`lib/dominio/receitas.dart`](lib/dominio/receitas.dart), [`lib/telas/receitas_tela.dart`](lib/telas/receitas_tela.dart) | [`test/receitas_test.dart`](test/receitas_test.dart), [`test/receitas_dominio_test.dart`](test/receitas_dominio_test.dart) |
| Barra de abas de vidro (contraste e posição do botão) | [`lib/telas/inicio_tela.dart`](lib/telas/inicio_tela.dart) | [`test/barra_de_vidro_test.dart`](test/barra_de_vidro_test.dart) |
| Treino: catálogo no banco, modelos, sessões, séries, métricas do doc 09 e backup | [`lib/dados/treinos.dart`](lib/dados/treinos.dart), [`lib/dominio/treino.dart`](lib/dominio/treino.dart), [`lib/telas/treino_tela.dart`](lib/telas/treino_tela.dart) | [`test/treinos_test.dart`](test/treinos_test.dart), [`test/treino_dominio_test.dart`](test/treino_dominio_test.dart) |
| Hábitos: tipos, frequência, sequência, automáticos pelo diário, meta e treino, calendário e backup | [`lib/dados/habitos.dart`](lib/dados/habitos.dart), [`lib/dominio/habitos.dart`](lib/dominio/habitos.dart), [`lib/telas/habitos_tela.dart`](lib/telas/habitos_tela.dart) | [`test/habitos_dominio_test.dart`](test/habitos_dominio_test.dart), [`test/habitos_test.dart`](test/habitos_test.dart), [`test/habitos_tela_test.dart`](test/habitos_tela_test.dart) |

Falta na fase 0, e depende do usuário: conferência de 20 alimentos contra o PDF da TACO e o roteiro de teste no aparelho ([docs/15](docs/15-build-e-assinatura.md#6-roteiro-de-teste-da-fase-0-no-aparelho)).

## Como gerar, instalar e atualizar o APK

O workflow [`APK`](.github/workflows/apk.yml) roda análise, testes e gera o APK a cada push e pull request; o arquivo fica nos artefatos da execução. A chave de assinatura entra como segredo do repositório. Cada push na main publica uma release, e o app instalado oferece a atualização sozinho. Passo a passo em [docs/15-build-e-assinatura.md](docs/15-build-e-assinatura.md).

## Estrutura

```
lib/
  main.dart            abre o banco cifrado e o app
  tema.dart            tema claro e escuro da marca (Material 3)
  dados/               banco (drift), chave do banco, repositório de peso
  saude/               serviço do Health Connect
  backup/              formato do arquivo cifrado e exportação/restauração
  externo/             cliente do Open Food Facts
  atualizacao/         busca e instalação da versão nova
  telas/               telas
  dominio/             regras puras: macros, metas, cálculo da meta, métricas de treino
  util/                UUID, datas e números em português
test/                  testes de unidade
android/               projeto Android (manifesto, ícone, assinatura, canal do instalador)
drift_schemas/         snapshots do esquema do banco por versão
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
- Ícones: Tabler Icons (MIT), pelo pacote `flutter_tabler_icons`.
- Ícone: imagem gerada pelo usuário; ver [brand/final/LEIA-ME.md](brand/final/LEIA-ME.md).
