<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="brand/final/logotipo/escalada-horizontal-fundo-escuro.png">
    <img src="brand/final/logotipo/escalada-horizontal-fundo-claro.png" alt="Escalada" width="360">
  </picture>
</p>

# Escalada

App pessoal de saúde para Android: dieta com macros, receitas, treino de força, hábitos e progresso corporal, integrado ao Health Connect. Feito em Flutter para um único usuário e um único aparelho, instalado direto pelo APK, sem servidor, sem conta e sem coleta de dados.

## Telas

Capturas geradas pelo próprio código das telas, com dados de exemplo (como gerar de novo em [Desenvolvimento](#desenvolvimento)). O tema escuro é o principal; o claro acompanha o do sistema.

| Início | Dieta | Receitas |
|:-:|:-:|:-:|
| <img src="docs/capturas/inicio.png" width="240" alt="Início com barras de calorias e macros contra a meta e sugestões para fechar o dia"> | <img src="docs/capturas/alimentacao.png" width="240" alt="Diário com as barras do dia e as refeições registradas"> | <img src="docs/capturas/receitas.png" width="240" alt="Carta de receita com a faixa da refeição, a porção calculada pelo que falta da meta, kcal e macros em blocos e os botões Agora não e Quero"> |
| **Buscar alimento** | **Seus dados** | **Meta diária** |
| <img src="docs/capturas/buscar-alimento.png" width="240" alt="Busca por frango na TACO, com favorito marcado"> | <img src="docs/capturas/seus-dados.png" width="240" alt="Dados do corpo usados no cálculo da meta"> | <img src="docs/capturas/meta.png" width="240" alt="Meta calculada com gasto basal, gasto do dia e ajuste pelo objetivo"> |
| **Treino** | **Sessão** | **Hábitos** |
| <img src="docs/capturas/treino.png" width="240" alt="Botão para registrar esporte ou atividade, modelos de treino e histórico com séries e volume"> | <img src="docs/capturas/sessao.png" width="240" alt="Sessão em andamento com a última execução de cada exercício"> | <img src="docs/capturas/habitos.png" width="240" alt="Hábitos de água, leitura, alongamento e os automáticos de dieta e treino, com a semana em pontos"> |
| **Progresso** | **Início, tema claro** | **Vidro ao rolar** |
| <img src="docs/capturas/progresso.png" width="240" alt="Gráficos de peso com tendência, aderência à dieta e treino"> | <img src="docs/capturas/inicio-claro.png" width="240" alt="Início no tema claro"> | <img src="docs/capturas/vidro.png" width="240" alt="Início rolado, com os cartões passando por baixo da barra do topo e da barra de abas de vidro"> |

## Estado

Fase 1 do [roadmap](docs/10-roadmap.md), passos 1 a 6 (metas, diário e Início; treino; preferências e receitas; hábitos; Health Connect completo; Progresso e dados). No primeiro uso, boas-vindas com o logotipo levam à meta diária e às restrições. O app abre no Início, com as kcal que faltam em destaque e os macros em colunas; a aba Dieta tem o diário (busca na TACO, favoritos, recentes, código de barras, cadastro pelo rótulo, alimento próprio, porções, registro rápido, copiar refeição e desfazer); a meta pode ser calculada pelos dados do corpo, com as fórmulas e fontes em [docs/07](docs/07-nutricao-e-macros.md#cálculo-da-meta); a aba Treino tem o catálogo de 876 exercícios do free-exercise-db, 246 com nome em português (renomear, ocultar, criar próprio), modelos, sessão com a última execução como referência, cronômetro de descanso e resumo com volume e recordes ([docs/09](docs/09-exercicios-e-progresso.md)); a aba Dieta tem também Receitas: cartas por refeição com a porção calculada pelo que falta da meta, deslizar para "Quero" ou "Agora não", escolhidas do dia, cadastro de receita própria e preferências de gosto, exclusão e alergia ([docs/08](docs/08-sugestoes-e-preferencias.md#como-está-no-app-fase-1-passo-3)); o Início sugere alimentos para fechar o dia; a aba Hábitos cria hábitos do zero ou por modelo (água, sono, passos e os automáticos dieta registrada, dentro da meta e treino), com registro rápido no Início, sequência, semana em pontos e calendário do mês ([docs/13](docs/13-habitos.md#como-está-no-app-fase-1-passo-4)); o Health Connect recebe peso, refeições, treinos e água, e devolve peso, água, passos e sono, com o estado de cada tipo em Ajustes ([docs/02](docs/02-arquitetura.md#como-está-no-app-fase-1-passo-5)); a aba Progresso tem gráficos de peso com tendência, aderência à dieta com calendário, frequência, séries por músculo, 1RM e volume por exercício e taxa dos hábitos, cada um com resumo em texto e tabela, além do peso e da atualização do app ([docs/09](docs/09-exercicios-e-progresso.md#como-está-no-app-fase-1-passo-6-parte-1)). Medidas corporais (% de gordura, cintura, quadril, peito, braços e coxas) têm cartão próprio, gráfico e tabela; peso e % de gordura vão e vêm do Health Connect. Formulários têm o Salvar fixo embaixo, o botão flutuante recolhe ao rolar e cada hábito tem um botão redondo só (marcar ou somar). Ajustes, em grupos, tem o backup cifrado, o tema (sistema, claro ou escuro), a exportação CSV do diário, das séries e das medidas e "Apagar tudo"; na fase 2 entraram a leitura da tabela nutricional por foto, o bloqueio do app com digital, rosto ou senha do aparelho, o cardio com duração e distância e o registro de esportes e atividades por tempo, como 1 h de judô ou de academia ([docs/09](docs/09-exercicios-e-progresso.md), regra 12) ([docs/04](docs/04-armazenamento-de-dados.md#exportação-legível), [docs/05](docs/05-seguranca.md)).

Partes do app e onde são testadas:

| Parte | Onde | Teste |
|---|---|---|
| Banco SQLite cifrado (SQLite3MultipleCiphers via drift), chave de 256 bits no Android Keystore | [`lib/dados/`](lib/dados) | Repositório em [`test/pesos_e_backup_test.dart`](test/pesos_e_backup_test.dart); a cifra em si só roda no aparelho |
| Health Connect: peso, refeições, treinos e água gravados sem duplicar; peso, água, passos e sono importados | [`lib/saude/health_connect.dart`](lib/saude/health_connect.dart), [`lib/telas/health_connect_tela.dart`](lib/telas/health_connect_tela.dart) | [`test/health_connect_test.dart`](test/health_connect_test.dart) (fila de envio e conversões); troca real só no aparelho ([docs/15](docs/15-build-e-assinatura.md)) |
| Backup cifrado com senha (AES-256-GCM, PBKDF2-SHA-256 com 600 mil iterações) | [`lib/backup/`](lib/backup) | [`test/formato_backup_test.dart`](test/formato_backup_test.dart) e restauração completa |
| Bloqueio do app (cobertura, tempo fora, aparelho sem bloqueio de tela) | [`lib/telas/bloqueio.dart`](lib/telas/bloqueio.dart) | [`test/bloqueio_test.dart`](test/bloqueio_test.dart) |
| Leitura da tabela nutricional por foto (texto reconhecido no aparelho) | [`lib/dominio/rotulo.dart`](lib/dominio/rotulo.dart), [`lib/telas/adicionar_alimento_tela.dart`](lib/telas/adicionar_alimento_tela.dart) | [`test/rotulo_test.dart`](test/rotulo_test.dart) |
| Leitura de código de barras com Open Food Facts, produto salvo para uso sem rede | [`lib/externo/`](lib/externo), [`lib/telas/codigo_barras_tela.dart`](lib/telas/codigo_barras_tela.dart) | [`test/open_food_facts_test.dart`](test/open_food_facts_test.dart) |
| Atualização do app pelas releases do GitHub | [`lib/atualizacao/`](lib/atualizacao), `MainActivity.kt` | [`test/atualizador_test.dart`](test/atualizador_test.dart) |
| Diário, metas e catálogo TACO importado do APK | [`lib/dados/`](lib/dados), [`lib/telas/`](lib/telas) | [`test/diario_test.dart`](test/diario_test.dart), [`test/diario_tela_test.dart`](test/diario_tela_test.dart), [`test/migracoes_test.dart`](test/migracoes_test.dart) |
| Cálculo da meta (Mifflin-St Jeor, Cunningham, FAO/WHO/UNU, ISSN) | [`lib/dominio/calculo_meta.dart`](lib/dominio/calculo_meta.dart) | [`test/calculo_meta_test.dart`](test/calculo_meta_test.dart) |
| Catálogo de exercícios (free-exercise-db) em JSON versionado | [`dados/exercicios.json`](dados/exercicios.json) | [`dados/scripts/test_importar_exercicios.py`](dados/scripts/test_importar_exercicios.py) |
| Receitas e preferências: 683 receitas do catálogo, cartas, porção, pontuação, registro no diário, sugestões para fechar o dia e backup | [`lib/dados/receitas.dart`](lib/dados/receitas.dart), [`lib/dominio/receitas.dart`](lib/dominio/receitas.dart), [`lib/telas/receitas_tela.dart`](lib/telas/receitas_tela.dart) | [`test/receitas_test.dart`](test/receitas_test.dart), [`test/receitas_dominio_test.dart`](test/receitas_dominio_test.dart) |
| Vidro (contraste sobre o fundo pintado, através dos cartões e das barras, nas folhas e no botão; posição do botão; rótulos em 360 dp) | [`lib/tema.dart`](lib/tema.dart), [`lib/telas/comum.dart`](lib/telas/comum.dart), [`lib/telas/inicio_tela.dart`](lib/telas/inicio_tela.dart) | [`test/barra_de_vidro_test.dart`](test/barra_de_vidro_test.dart) |
| Texto pequeno só sobre vidro, nunca solto no fundo marmorizado (abas, sessão, busca e telas de formulário) | [`lib/telas/comum.dart`](lib/telas/comum.dart) (`CartaoVidro`, `LaminaDeVidro`) | [`test/texto_sobre_vidro_test.dart`](test/texto_sobre_vidro_test.dart) |
| Nada transborda nem quebra no meio da palavra em 360 dp (fonte 100%, 130% e 150%) e 320 dp (abas, barras de macros, receitas, busca de alimento, sessão de treino) | [`lib/tema.dart`](lib/tema.dart) (tokens), telas em [`lib/telas/`](lib/telas) | [`test/transbordo_test.dart`](test/transbordo_test.dart) |
| Treino: catálogo no banco, modelos, sessões, séries (força, cardio e esportes por tempo), registro rápido de atividade, métricas do doc 09 e backup | [`lib/dados/treinos.dart`](lib/dados/treinos.dart), [`lib/dominio/treino.dart`](lib/dominio/treino.dart), [`lib/telas/treino_tela.dart`](lib/telas/treino_tela.dart) | [`test/treinos_test.dart`](test/treinos_test.dart), [`test/treino_dominio_test.dart`](test/treino_dominio_test.dart) |
| Hábitos: tipos, frequência, sequência, automáticos pelo diário, meta e treino, calendário e backup | [`lib/dados/habitos.dart`](lib/dados/habitos.dart), [`lib/dominio/habitos.dart`](lib/dominio/habitos.dart), [`lib/telas/habitos_tela.dart`](lib/telas/habitos_tela.dart) | [`test/habitos_dominio_test.dart`](test/habitos_dominio_test.dart), [`test/habitos_test.dart`](test/habitos_test.dart), [`test/habitos_tela_test.dart`](test/habitos_tela_test.dart) |

Falta na fase 0, e depende do usuário: conferência de 20 alimentos contra o PDF da TACO e o roteiro de teste no aparelho ([docs/15](docs/15-build-e-assinatura.md#6-roteiro-de-teste-da-fase-0-no-aparelho)).

## Instalar no celular

Precisa de Android 9 ou mais novo (o Health Connect exige a API 28).

1. No celular, abra a [última release](https://github.com/leocoradi/escalada/releases/latest) e baixe o `escalada.apk`.
2. Abra o arquivo pelo navegador ou pelo gerenciador de arquivos. O Android pede para permitir "instalar apps desconhecidos" para esse app; permita só para ele.
3. Na primeira abertura, o app cria o banco cifrado e importa a TACO e o catálogo de exercícios. O cartão Health Connect, na aba Progresso, pede a permissão de ler e gravar peso; sem ele o app funciona igual.

Versões novas aparecem sozinhas: ao abrir, o app consulta as releases e mostra "Versão X disponível"; "Atualizar" confere o SHA-256 do APK e abre o instalador. Faça um backup antes (Ajustes > Backup > Exportar backup). Se o app instalado veio de um APK de teste, assinado com outra chave, a atualização não passa; o caminho está em [docs/15, seção 4](docs/15-build-e-assinatura.md#4-atualizar-pelo-próprio-app).

## Como o APK é gerado

O workflow [`APK`](.github/workflows/apk.yml) roda em cada push e pull request que mexe em código (só `docs/`, `brand/` ou `.md` não disparam), em três jobs paralelos: um confere o código gerado do drift, `flutter analyze` e o teste do importador de exercícios; outro roda `flutter test`; o terceiro gera o APK de release ofuscado, só para arm64 (celulares de 64 bits). O APK de cada execução fica nos artefatos (`escalada-apk`). Em push na `main`, com a chave de assinatura cadastrada como segredo do repositório e os três jobs aprovados, o workflow publica a release `build-N`, que é a que o app instalado baixa. Chave, segredos e roteiro de teste no aparelho: [docs/15-build-e-assinatura.md](docs/15-build-e-assinatura.md).

## Desenvolvimento

Flutter 3.50.1 (Dart 3.14). Testes e análise rodam sem Android SDK; o APK precisa dele (ou do workflow).

```sh
flutter pub get
dart run build_runner build   # depois de mudar tabelas em lib/dados/banco.dart
flutter analyze
flutter test
flutter build apk --release   # só com Android SDK 37; assinatura em docs/15
```

O código gerado do drift (`*.g.dart`) fica no repositório; o workflow falha se ele estiver desatualizado.

As capturas da seção [Telas](#telas) saem de [`tool/capturas/capturas_test.dart`](tool/capturas/capturas_test.dart), que monta as telas de verdade sobre um banco em memória com dados de exemplo (refeições da TACO, meta calculada, pesos de um mês, dois treinos e cinco hábitos). Depois de mudar uma tela:

```sh
flutter test tool/capturas --update-goldens
```

As imagens vão para [`docs/capturas/`](docs/capturas). O arquivo fica fora de `test/` para não entrar no `flutter test` do workflow: a imagem muda com a versão do Flutter e não é critério de aceite. O Health Connect não existe no teste, então a aba Progresso aparece com ele indisponível.

Regras para mudar o código (camadas, método, interface e o que nunca fazer): [CLAUDE.md](CLAUDE.md) e [docs/14](docs/14-diretrizes-de-codigo-e-design.md).

## Estrutura

```
lib/
  main.dart            abre o banco cifrado e o app
  tema.dart            tema claro e escuro da marca (Material 3)
  dados/               banco (drift) e repositórios: única porta de escrita
  saude/               serviço do Health Connect (único que fala com ele)
  backup/              formato do arquivo cifrado e exportação/restauração
  externo/             cliente do Open Food Facts
  atualizacao/         busca e instalação da versão nova
  telas/               telas
  dominio/             regras puras: macros, metas, cálculo da meta, métricas de treino
  util/                UUID, datas e números em português
test/                  testes de unidade e de tela
tool/capturas/         gerador das capturas de tela do README
android/               projeto Android (manifesto, ícone, assinatura, canal do instalador)
drift_schemas/         snapshots do esquema do banco por versão
assets/fonts/          Inter e Cinzel (SIL Open Font License), embutidas
docs/                  planejamento (01 a 13), diretrizes (14, 15) e capturas
dados/                 base de alimentos, pratos, receitas e exercícios pronta para importar
brand/                 ícone, logotipo e manual da marca
.github/workflows/     build do APK
```

## Documentação

Cada assunto tem um documento dono; os outros só apontam para ele. Índice com status e as decisões do usuário em [docs/README.md](docs/README.md).

| Documento | O que responde |
|---|---|
| [01 · Visão e product blueprint](docs/01-visao-e-product-blueprint.md) | Problema, usuário, escopo do MVP e critérios de aceite |
| [02 · Arquitetura](docs/02-arquitetura.md) | Componentes, offline, Health Connect, distribuição |
| [03 · UX e UI](docs/03-ux-ui.md) | Navegação, fluxos, wireframes, acessibilidade |
| [04 · Armazenamento de dados](docs/04-armazenamento-de-dados.md) | Entidades, esquema, backup, migrações |
| [05 · Segurança](docs/05-seguranca.md) | Ameaças, criptografia, segredos, privacidade |
| [06 · Funcionalidades](docs/06-funcionalidades.md) | Funções por módulo e prioridade |
| [07 · Nutrição e macros](docs/07-nutricao-e-macros.md) | Cálculo de kcal e macros, metas e as fórmulas da meta calculada |
| [08 · Sugestões e preferências](docs/08-sugestoes-e-preferencias.md) | Gosto, exclusão, alergia e receitas com deslizar |
| [09 · Exercícios e progresso](docs/09-exercicios-e-progresso.md) | Catálogo, séries, métricas de treino e de corpo |
| [10 · Roadmap](docs/10-roadmap.md) | Fases e critérios para avançar |
| [11 · Referências open source](docs/11-referencias-open-source.md) | Projetos parecidos e atividade |
| [12 · Bibliotecas e bases de dados](docs/12-bibliotecas-e-bases-de-dados.md) | Bases de alimentos, receitas e exercícios; pacotes Flutter |
| [13 · Hábitos](docs/13-habitos.md) | Tipos de hábito, metas, registro e sequência |
| [14 · Diretrizes de código e design](docs/14-diretrizes-de-codigo-e-design.md) | Método ponytail e regras de interface em Material 3 |
| [15 · Build, assinatura e instalação](docs/15-build-e-assinatura.md) | Chave, segredos, instalação, atualização e roteiro de teste |
| [dados/README.md](dados/README.md) | Origem e regras da base de alimentos, pratos e receitas |
| [brand/final/LEIA-ME.md](brand/final/LEIA-ME.md) e [manual da marca](brand/manual/manual-da-marca.html) | Ícone, logotipo, cores e fontes |

## Privacidade

Os dados ficam só no aparelho, num banco SQLite cifrado com chave guardada no Android Keystore. O app não tem conta nem servidor. A rede só é usada por dois serviços: o do Open Food Facts, que manda apenas o código de barras lido, e o de atualização, que consulta a release mais nova no GitHub e baixa o APK. A leitura do código de barras e da foto do rótulo roda no aparelho (ML Kit); as métricas de uso que o ML Kit mandaria ao Google estão desligadas no manifesto, o que ainda não foi conferido com captura de rede. O backup é um arquivo cifrado com a senha escolhida na hora. Detalhes em [docs/05](docs/05-seguranca.md).

## Licenças de terceiros

- TACO 4ª ed. (NEPA/UNICAMP, 2011): reprodução permitida com citação da fonte.
- free-exercise-db (Unlicense): catálogo de exercícios.
- Fontes Inter e Cinzel: SIL Open Font License ([`assets/fonts/`](assets/fonts)).
- Ícones: Tabler Icons (MIT), pelo pacote `flutter_tabler_icons`.
- Ícone: imagem gerada pelo usuário; ver [brand/final/LEIA-ME.md](brand/final/LEIA-ME.md).
