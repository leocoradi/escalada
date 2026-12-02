# 15 · Build, assinatura e instalação

## Objetivo

Explicar como o APK é gerado, assinado e instalado, e listar o roteiro de teste da fase 0 no aparelho ([10](10-roadmap.md)). As regras de segurança da chave estão em [05](05-seguranca.md).

## Decisões

| Decisão | Motivo |
|---|---|
| O APK é gerado pelo GitHub Actions ([`.github/workflows/apk.yml`](../.github/workflows/apk.yml)) | Não exige Flutter nem Android SDK no computador do usuário. O mesmo workflow roda análise e testes. |
| A chave de assinatura entra no Actions como segredo do repositório | O arquivo `.jks` e as senhas nunca vão para o git (`.gitignore`). |
| Sem segredos, o APK sai com chave de debug descartável | Serve para testar a primeira instalação, mas não atualiza um app instalado com outra chave. |
| Flutter 3.50.1, Dart 3.14, `minSdk 28`, `compileSdk 37` | Versão estável em 02/12/2026; o Health Connect exige API 28; o plugin `health` 14 pede compilar com API 37. |

## Requisitos

### 1. Gerar a chave de assinatura (uma vez)

Num computador com Java (o `keytool` vem com qualquer JDK 17+):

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
3. Antes de instalar uma versão nova por cima, faça um backup pelo app (Menu > Exportar backup).

### 4. Build local (opcional)

Com Flutter 3.50.1 e Android SDK 37 instalados:

```sh
flutter pub get
dart run build_runner build   # só se mudar tabelas do drift
flutter test
flutter build apk --release --obfuscate --split-debug-info=build/simbolos
```

Para assinar localmente, crie `android/key.properties` (fora do git):

```properties
storeFile=/caminho/para/escalada.jks
storePassword=...
keyAlias=escalada
keyPassword=...
```

### 5. Roteiro de teste da fase 0 no aparelho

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

Para inspecionar o banco cifrado (opcional, exige depuração USB e build de debug): `adb exec-out run-as app.escalada.escalada cat app_flutter/escalada.sqlite > escalada.sqlite`; abrir com `sqlite3` comum deve falhar com "file is not a database".

## Fora de escopo

- Publicação na Play Store e assinatura pelo Play App Signing.
- Atualização automática do app.

## Em aberto

- Versão do Android do aparelho do usuário (define se o Health Connect vem no sistema).
- O build do Actions ainda não foi conferido no aparelho; os testes de banco cifrado e Health Connect só rodam lá.

## Fontes

- Assinatura de apps Android: https://developer.android.com/studio/publish/app-signing
- Plugin `health`, README (manifesto, API 37, `FlutterFragmentActivity`): https://github.com/carp-dk/carp-health-flutter
- `sqlite3.dart`, `doc/hook.md` (SQLite3MultipleCiphers por `user_defines`): https://github.com/simolus3/sqlite3.dart
