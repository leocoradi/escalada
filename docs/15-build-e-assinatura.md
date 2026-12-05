# 15 · Build, assinatura e instalação

## Objetivo

Explicar como o APK é gerado, assinado, instalado e atualizado, e listar o roteiro de teste da fase 0 no aparelho ([10](10-roadmap.md)). As regras de segurança da chave estão em [05](05-seguranca.md).

## Decisões

| Decisão | Motivo |
|---|---|
| O APK é gerado pelo GitHub Actions ([`.github/workflows/apk.yml`](../.github/workflows/apk.yml)) | Não exige Flutter nem Android SDK no computador do usuário. O mesmo workflow roda análise e testes. |
| A chave de assinatura entra no Actions como segredo do repositório | O arquivo `.jks` e as senhas nunca vão para o git (`.gitignore`). |
| O app se atualiza sozinho a partir das releases do GitHub | Pedido do usuário (02/12/2026): não instalar versão nova à mão. Cada push na main com a chave configurada publica a release `build-N`. |
| Sem segredos, o APK sai com chave de debug descartável | Serve para testar a primeira instalação, mas não atualiza um app instalado com outra chave. |
| `android/app/proguard-rules.pro` ignora as línguas opcionais do ML Kit, e o lint Android do release fica desligado (`checkReleaseBuilds = false`) | Desde o PR #17 o build falhava: o R8 não achava os reconhecedores de chinês, japonês, coreano e devanágari, que o app não usa, e o lint travava dentro do `image_picker_android`. O Dart continua passando pelo `flutter analyze`. |
| O APK de release leva só `arm64-v8a`, com as bibliotecas nativas comprimidas (`useLegacyPackaging`) | Pedido do usuário (05/12/2026): atualização e testes demoravam. O APK universal (arm, arm64 e x86_64, bibliotecas sem compressão) tinha 117,5 MB no build-52; só arm64 são ~46 MB e, comprimido, ~25 MB (medido nas bibliotecas do build-52). Celular com Android de 32 bits não instala este APK. As bibliotecas extraídas na instalação ocupam ~38 MB fora do APK. |
| Workflow em três jobs paralelos (verificação, testes, APK), cache do Gradle e nada roda quando só mudam `docs/`, `brand/` ou `.md` | A verificação e os testes deixam de somar ao tempo do APK. A release `build-N` só é publicada depois que os três passam. |
| Flutter 3.50.1, Dart 3.14, `minSdk 28`, `compileSdk 37` | Versão estável em 02/12/2026; o Health Connect exige API 28; o plugin `health` 14 pede compilar com API 37. |

## Requisitos

### 1. Gerar a chave de assinatura (uma vez)

Feito em 02/12/2026: a chave foi gerada no ambiente de desenvolvimento a pedido do usuário (RSA 4096, alias `escalada`, impressão digital SHA-256 `69:AA:3B:04:C7:A3:FE:4A:7B:F1:26:B5:F5:E2:50:43:28:59:F9:A0:AB:58:CF:4C:2A:94:AB:3A:3F:B9:DB:20`) e entregue ao usuário para guardar; a cópia de trabalho foi apagada. Para gerar outra (por exemplo, se esta for perdida antes da primeira instalação), num computador com Java (o `keytool` vem com qualquer JDK 17+):

```sh
keytool -genkeypair -v -keystore escalada.jks -alias escalada \
  -keyalg RSA -keysize 4096 -validity 36500
```

Guarde `escalada.jks` e as duas senhas em **dois lugares** (por exemplo, gerenciador de senhas e um pendrive). Perder a chave obriga a desinstalar o app para instalar uma versão nova, o que apaga o banco; só o backup cifrado salva os dados nesse caso.

### 2. Cadastrar os segredos no GitHub

Em *Settings > Secrets and variables > Actions > New repository secret*:

| Segredo | Valor |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | Saída de `base64 -w0 escalada.jks` (no macOS: `base64 -i escalada.jks`) |
| `ANDROID_KEYSTORE_PASSWORD` | Senha do keystore |
| `ANDROID_KEY_ALIAS` | `escalada` |
| `ANDROID_KEY_PASSWORD` | Senha da chave (igual à do keystore, se o `keytool` não pediu outra) |

### 3. Baixar e instalar o APK

1. Em *Actions > APK*, abra a execução mais recente que terminou com sucesso e baixe o artefato `escalada-apk` (um zip com `app-release.apk`).
2. Copie o APK para o celular e abra pelo gerenciador de arquivos. Dê a permissão "instalar apps desconhecidos" só a esse app.
3. Antes de instalar uma versão nova por cima, faça um backup pelo app (Ajustes > Backup > Exportar backup).

### 4. Atualizar pelo próprio app

O repositório é público (decisão do usuário em 02/12/2026), então o app consulta as releases sem credencial.

1. Ao abrir, o app consulta a release mais nova; se o número dela for maior que o instalado, aparece "Versão X disponível". Pelo Menu > Atualizar app a consulta é feita na hora.
2. "Atualizar" lembra do backup, baixa o APK, confere o SHA-256 publicado pelo GitHub e abre o instalador do Android. Na primeira vez, o Android pede para permitir que o Escalada instale apps.
3. O número da versão (`versionCode`) é o número da execução do Actions; o app só oferece release com número maior que o instalado.

Limite: o APK de teste com chave de debug (antes dos segredos) não aceita atualização por cima; o Android só diz "App não instalado". O app confere a assinatura do APK baixado antes de abrir o instalador e, se for outra chave, explica o caminho: faça backup, desinstale, instale a versão assinada da página de releases (`https://github.com/leocoradi/escalada/releases/latest`) e restaure. Aconteceu em 02/12/2026 com o APK das execuções 3 e 5, geradas antes dos segredos; a release `build-6` foi a primeira assinada.

### 5. Build local (opcional)

Com Flutter 3.50.1 e Android SDK 37 instalados:

```sh
flutter pub get
dart run build_runner build   # só se mudar tabelas do drift
flutter test
flutter build apk --release --target-platform android-arm64 --obfuscate --split-debug-info=build/simbolos
```

Para assinar localmente, crie `android/key.properties` (fora do git):

```properties
storeFile=/caminho/para/escalada.jks
storePassword=...
keyAlias=escalada
keyPassword=...
```

### 6. Roteiro de teste da fase 0 no aparelho

Critérios do doc [10](10-roadmap.md). Anote o resultado de cada linha.

| # | Teste | Esperado |
|---|---|---|
| 1 | Abrir o app, registrar 2 pesos, fechar e reiniciar o celular | Os 2 pesos continuam lá |
| 2 | Instalar por cima um APK novo assinado com a mesma chave | Pesos continuam lá |
| 3 | Conectar ao Health Connect e registrar um peso | O peso aparece no app Health Connect, com o Escalada como origem |
| 4 | Editar esse peso no Escalada | No Health Connect o valor muda e não surge um segundo registro |
| 5 | Excluir esse peso no Escalada | Some do Health Connect |
| 6 | Gravar um peso direto no app Health Connect e voltar ao Escalada | Aparece uma vez, com a origem; sair e voltar não duplica |
| 7 | Descartar no Escalada o peso importado e voltar ao app | Não é importado de novo |
| 8 | Exportar backup, excluir os pesos, restaurar com a senha certa | Pesos voltam |
| 9 | Restaurar com senha errada | Mensagem "Senha errada ou arquivo alterado." e nada muda |
| 10 | Ativar tema escuro e claro do sistema e fonte grande (1,3×) | Textos legíveis, nada cortado |
| 11 | TalkBack ligado: registrar um peso | Todos os botões e campos têm nome falado |
| 12 | Menu > Ler código de barras em 20 produtos comprados | Contagem "Produtos lidos" e "completos" na tela; anotar o resultado no doc 12 |
| 13 | Ler de novo um produto já lido, em modo avião | Aparece na hora, sem rede |
| 14 | Menu > Atualizar app, depois de um novo push na main | Oferece a versão nova, instala por cima e os pesos continuam lá |

#### Health Connect completo (fase 1, passo 5)

| # | Teste | Esperado |
|---|---|---|
| 15 | Ajustes > Health Connect > Permissões, conceder tudo | Os seis tipos aparecem como permitidos |
| 16 | Registrar um almoço no diário; depois editar a quantidade e excluir um item | No Health Connect, um único registro de nutrição "Almoço" com o total atualizado |
| 17 | Finalizar um treino | Aparece um exercício de musculação com o nome do treino, início e fim |
| 18 | Criar o hábito Água e tocar +250 | 0,25 L de água no Health Connect; Desfazer apaga |
| 19 | Gravar água em outro app e voltar ao Escalada | Soma no hábito Água uma vez; sair e voltar não duplica |
| 20 | Com o hábito Passos, abrir o app depois de caminhar | Passos do dia preenchidos, se algum app grava passos no Health Connect |
| 21 | Com o hábito Sono e um app que grava sono | A noite conta no dia em que acordou |
| 22 | Desligar "Enviar refeições" e registrar uma refeição | Nada novo de nutrição no Health Connect |

Para inspecionar o banco cifrado (opcional, exige depuração USB e build de debug): `adb exec-out run-as app.escalada.escalada cat app_flutter/escalada.sqlite > escalada.sqlite`; abrir com `sqlite3` comum deve falhar com "file is not a database".

## Fora de escopo

- Publicação na Play Store e assinatura pelo Play App Signing.

## Em aberto

- Versão do Android do aparelho do usuário (define se o Health Connect vem no sistema).
- O build do Actions ainda não foi conferido no aparelho; os testes de banco cifrado e Health Connect só rodam lá.

## Fontes

- Assinatura de apps Android: https://developer.android.com/studio/publish/app-signing
- Plugin `health`, README (manifesto, API 37, `FlutterFragmentActivity`): https://github.com/carp-dk/carp-health-flutter
- `sqlite3.dart`, `doc/hook.md` (SQLite3MultipleCiphers por `user_defines`): https://github.com/simolus3/sqlite3.dart
