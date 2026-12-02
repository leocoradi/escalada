# 05 · Segurança

## Objetivo

Definir a modelagem de ameaças, autenticação, criptografia em repouso e em trânsito, gestão de segredos, privacidade dos dados de saúde (incluindo o Health Connect), e backup e restauração do ponto de vista de segurança. O formato do backup e o esquema ficam em [04](04-armazenamento-de-dados.md); a integração com o Health Connect, em [02](02-arquitetura.md).

## Decisões

| Decisão | Motivo |
|---|---|
| Sem servidor e sem conta | Elimina vazamento em servidor, roubo de sessão e ataques à API. |
| Banco SQLite cifrado desde o MVP, com chave aleatória de 256 bits guardada no Android Keystore (`flutter_secure_storage`) | Com app nativo, cifrar em repouso tem custo baixo e não exige senha a cada abertura. Protege contra extração do arquivo do banco. |
| Backup sempre cifrado: AES-GCM 256 com chave derivada da senha por PBKDF2-SHA-256 | O arquivo de backup sai do aparelho e é o ponto mais exposto. |
| Backup automático do Android desligado (`android:allowBackup="false"`) | Evita cópia do banco para a nuvem do Google fora do controle do usuário; o banco seria ilegível sem a chave do Keystore. |
| Permissões do Health Connect pedidas por tipo de dado, só as usadas no MVP | Menor exposição; o usuário vê e revoga cada uma nas configurações do Health Connect. |
| Nenhuma telemetria, analytics, crash reporting externo ou SDK de anúncios | Dado de saúde não sai do aparelho. |
| ML Kit (código de barras e texto do rótulo) com o envio de métricas desligado no manifesto | O ML Kit roda no aparelho e não envia imagem nem texto, mas manda ao Google dados de diagnóstico: modelo e versão do Android, nome e versão do app, um identificador por instalação, latência, formato e tamanho da imagem, códigos de erro ([página de dados do ML Kit](https://developers.google.com/ml-kit/android-data-disclosure), consultada em 02/12/2026). A página não oferece opção para desligar. O app tira do manifesto o registro do backend `cct` da biblioteca `datatransport`, por onde esses eventos saem; sem ele, a biblioteca apaga os eventos sem enviar (`Uploader`: "Unknown backend ... deleting event batch"). **Não verificado com captura de rede no aparelho**, e o que passar pelos Google Play Services não é coberto por isso. |
| Permissão `INTERNET` usada só pelo cliente do Open Food Facts e pela atualização do app | A leitura de código de barras entrou no MVP (02/12/2026). O código de rede fica em dois serviços (`lib/externo/`, `lib/atualizacao/`): um envia só o código de barras, o outro não envia nada além do pedido da versão mais nova. |
| Repositório público e atualização pelo próprio app a partir das releases do GitHub (pedidos do usuário em 02/12/2026) | Evita copiar APK à mão. O Android só instala por cima com a mesma assinatura; o app ainda confere o SHA-256 publicado pelo GitHub. Exige `REQUEST_INSTALL_PACKAGES` e confirmação do usuário a cada instalação. Público, o código e os APKs ficam visíveis; nenhum dos dois tem dado do usuário, e a chave de assinatura fica só nos segredos do Actions. |

## Requisitos

### Modelagem de ameaças (STRIDE simplificado)

| Ativo | Ameaça | Cenário | Controle |
|---|---|---|---|
| Diário, peso e medidas | Divulgação | Alguém pega o celular desbloqueado | Bloqueio de tela do sistema; bloqueio do app (digital, rosto ou senha do aparelho), opcional em Ajustes |
| Diário, peso e medidas | Divulgação | Extração do arquivo do banco (aparelho com root, backup ADB, perícia) | Banco cifrado; chave no Keystore; `allowBackup=false` |
| Diário, peso e medidas | Divulgação | Arquivo de backup vazado (nuvem pessoal, e-mail) | Backup cifrado; senha de no mínimo 12 caracteres |
| Peso, % de gordura, água, refeições, treinos | Divulgação | Outro app instalado lê os dados no Health Connect | Leitura exige permissão por tipo concedida pelo usuário; revisar permissões no Health Connect periodicamente; escrita de refeições pode ser desligada |
| Medidas e peso | Adulteração | Outro app grava peso errado no Health Connect e o app importa | Importação mostra a origem (pacote do app) e permite descartar; só importa de apps permitidos pelo usuário (próxima fase) |
| Código do app | Adulteração | APK trocado por versão maliciosa | APK assinado com chave própria; o Android recusa atualização com outra assinatura |
| Diário | Adulteração | Backup alterado ou corrompido | AES-GCM autentica o conteúdo; importação valida esquema antes de gravar |
| Diário | Indisponibilidade | Perda ou troca do aparelho | Backup manual; a data do último aparece na aba Progresso (sem lembrete, por decisão do usuário) |
| Diário | Indisponibilidade | Perda da chave de assinatura obriga a desinstalar o app | Cópia de segurança da chave e da senha da keystore fora do computador de build; backup antes de cada atualização |
| Diário | Indisponibilidade | Chave do Keystore inválida (troca de bloqueio de tela, restauração do aparelho) torna o banco ilegível | Backup cifrado com senha independe do Keystore; teste de restauração em aparelho limpo |
| Diário | Indisponibilidade | Migração de esquema com erro | Backup automático antes da migração; teste por migração |
| Consultas externas (código de barras no MVP; USDA na fase 2) | Divulgação | Termo de busca revela hábito alimentar ao provedor | Só sai o termo ou código de barras; sem identificador do usuário |

### Autenticação

- MVP: sem login. O app confia no bloqueio de tela do aparelho; o banco é aberto com a chave do Keystore.
- Bloqueio do app (fase 2, item 2; `lib/telas/bloqueio.dart`): opcional, em Ajustes > "Bloquear o app". Pede a digital, o rosto ou a senha do aparelho (`local_auth`, sem exigir biometria) ao abrir e ao voltar depois de 1, 5 ou 15 minutos fora do app (padrão 5). Regras:
  - Para ligar, a pessoa desbloqueia uma vez; sem bloqueio de tela no Android, o app avisa e não liga.
  - A cobertura fica acima de todas as telas e as mantém montadas: o que estava aberto ou sendo digitado continua lá depois do desbloqueio. O leitor de tela não vê o conteúdo enquanto travado.
  - A tela de senha do sistema não conta como saída do app. Câmera, seletor de arquivos e a tela do Health Connect contam: voltar depois do tempo escolhido pede de novo.
  - Se o bloqueio de tela do aparelho for removido depois, o app destrava em vez de ficar inacessível (o aparelho já está sem proteção).
  - A escolha fica em `app_meta` (`bloqueio_min`) e não entra no backup.
  - Limites: é um bloqueio de interface; o banco continua aberto pela chave do Keystore, como antes. A miniatura do app na tela de recentes do Android ainda mostra a última tela (não usa `FLAG_SECURE`, que também bloquearia capturas de tela).

### Criptografia em repouso

- **Banco**: SQLite3MultipleCiphers ou SQLCipher (escolha em [02](02-arquitetura.md)), chave aleatória de 256 bits gerada no primeiro uso com gerador criptográfico e guardada pelo `flutter_secure_storage` (Android Keystore).
- **Backup**: AES-GCM 256, IV aleatório de 12 bytes por arquivo, sal aleatório de 16 bytes, PBKDF2-SHA-256 com 600.000 iterações (valor da recomendação OWASP para PBKDF2-HMAC-SHA256, segundo meu conhecimento; não verificado nesta sessão). Cabeçalho guarda versão do formato, sal, IV e iterações.
- Senha do backup: mínimo de 12 caracteres; nunca é armazenada; sem recuperação.
- **Health Connect**: o armazenamento é do sistema; o app não controla a cifra desses dados (fora do controle do projeto).

### Criptografia em trânsito

- Só HTTPS; `usesCleartextTraffic="false"` e Network Security Config sem exceções.
- Destinos: API do Open Food Facts e `api.github.com` (atualização); USDA entra na fase 2.

### Código e build

- Dependências fixadas no `pubspec.lock`; revisão de cada nova dependência (licença é informativa, ver [12](12-bibliotecas-e-bases-de-dados.md); manutenção e permissões pedidas são o critério).
- Ofuscação de release (`--obfuscate --split-debug-info`) e R8 ligados.
- Logs de release sem conteúdo do diário.
- Texto vindo de bases externas e do Health Connect é validado (tipos, faixas numéricas, tamanho) antes de gravar.

### Gestão de segredos

| Segredo | Onde fica |
|---|---|
| Chave do banco | Android Keystore, gerada no aparelho |
| Chave de assinatura do APK e senhas da keystore | Fora do repositório; cópia cifrada em dois lugares (ex.: gerenciador de senhas e mídia offline) |
| Chave da API USDA (fase 2) | Informada em Ajustes e guardada no `flutter_secure_storage`; nunca no repositório. Chave sem custo e com limite; exposição aceita como risco baixo |
| Senha do backup | Só na memória do usuário ou no gerenciador de senhas dele |

### Privacidade dos dados de saúde

- Peso, medidas e dieta são dados pessoais sensíveis relativos à saúde segundo a LGPD (art. 5º, II). Com titular e controlador sendo a mesma pessoa em uso pessoal, a LGPD tende a não se aplicar (art. 4º, I), mas o app segue os mesmos princípios: mínimo de dados, sem compartilhamento, exportação e exclusão completas. Leitura jurídica é inferência, não parecer.
- O Health Connect exige uma tela de política de privacidade ligada ao app (README do plugin `health`). O app inclui uma tela local, em português, dizendo quais tipos lê e escreve e que nada sai do aparelho.
- Permissões do MVP: leitura e escrita de peso, % de gordura e água; escrita de nutrição e de exercício; leitura de sono e de passos. Nenhuma permissão de histórico ou de segundo plano. Declaradas no `AndroidManifest.xml` (fase 1, passo 5): `READ/WRITE_WEIGHT`, `WRITE_NUTRITION`, `WRITE_EXERCISE`, `READ/WRITE_HYDRATION`, `READ_STEPS`, `READ_SLEEP`; no passo 6, `READ/WRITE_BODY_FAT`. O README do plugin cita `ACTIVITY_RECOGNITION` para passos; o Health Connect pede só `READ_STEPS`, então o app não declara a outra. Se a leitura de passos falhar no aparelho, rever (não verificado).
- "Apagar tudo" em Ajustes apaga o banco, a chave do Keystore e, se o usuário marcar, os registros que o app escreveu no Health Connect. Como está no app (passo 6): pede a palavra APAGAR; apaga no Health Connect os vínculos já enviados (o que veio de outros apps fica), fecha o banco, apaga `escalada.sqlite` (e `-wal`, `-shm`, `-journal`) e a cópia `antes-da-restauracao.escalada`, e só então a chave; depois fecha o app. Na próxima abertura o app começa vazio, com chave nova. Os backups salvos fora do app não são tocados.

### Backup e restauração

- Regras de formato e transação: [04](04-armazenamento-de-dados.md).
- Teste de restauração em cada release, com senha correta e errada, e uma vez em aparelho limpo.
- Recomendação ao usuário: guardar o backup em dois lugares.

## Fora de escopo

- Proteção contra aparelho com root ou malware com privilégios.
- Controle sobre o que outros apps fazem com dados lidos do Health Connect depois que o usuário concede permissão.
- Auditoria externa de segurança e pentest.
- Recuperação de senha do backup.
- Conformidade formal com LGPD ou exigências da Play Store (o app não é publicado).

## Em aberto

- Esconder a miniatura nos recentes (`FLAG_SECURE`) quando o bloqueio estiver ligado: bloqueia também capturas de tela do app.
- Lista de apps de origem permitidos para importar peso do Health Connect, quando houver balança.

## Fontes

- Plugin `health`, README (permissões por tipo, reconhecimento de atividade para passos, tela de política de privacidade, `READ_HEALTH_DATA_HISTORY`, leitura em segundo plano): https://github.com/carp-dk/carp-health-flutter
- `flutter_secure_storage`: https://github.com/juliansteenbakker/flutter_secure_storage
- `sqlite3.dart` (SQLite3MultipleCiphers/SQLCipher): https://github.com/simolus3/sqlite3.dart
- `cryptography` (AES-GCM, PBKDF2): https://github.com/dint-dev/cryptography
- OWASP Password Storage Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html — valor de iterações não verificado nesta sessão.
- LGPD, Lei 13.709/2018: https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm — artigos citados de memória, não verificados nesta sessão.

## Pilar da tríade CIA com menos cobertura

**Disponibilidade.** Os dados existem só no aparelho até o usuário exportar o backup. Perda do celular, perda da chave de assinatura (que obriga a desinstalar o app) ou invalidação da chave do Keystore deixam o banco inacessível, e só o backup manual recupera os dados; não há lembrete (o usuário recusou), então depende de o usuário lembrar. Com o banco cifrado, a confidencialidade ficou mais coberta do que na versão PWA; a disponibilidade continua sem mitigação automática.
