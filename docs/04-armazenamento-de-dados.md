# 04 · Armazenamento de dados

## Objetivo

Definir as entidades, o esquema inicial, o que fica no aparelho e o que é trocado com o Health Connect, backup, exportação e versionamento do esquema. As regras de cálculo sobre esses dados ficam em [07](07-nutricao-e-macros.md) e [09](09-exercicios-e-progresso.md); a criptografia, em [05](05-seguranca.md); a regra de troca com o Health Connect, em [02](02-arquitetura.md).

## Decisões

| Decisão | Motivo |
|---|---|
| SQLite cifrado via drift, em um único arquivo no armazenamento interno do app | Funciona offline, suporta índices, transações e migrações tipadas; armazenamento interno não é acessível a outros apps. |
| Catálogos (TACO, exercícios) separados dos dados do usuário: alimentos do catálogo ficam na tabela `alimento` com `origem` `taco` ou `pof` e id estável (`taco:N`); porções do catálogo têm id `medida:...`; exercícios do free-exercise-db ficam em `exercicio` com id `fed:<origem_id>` | Reimportar o catálogo atualiza valores sem tocar no diário (os registros guardam snapshot); o backup leva só os dados do usuário, os favoritos do catálogo, os ajustes feitos em exercícios do catálogo (nome, oculto, descanso) e o "Nunca mostrar" das receitas do catálogo. Receita registrada no diário vira alimento `receita:<id>` ([08](08-sugestoes-e-preferencias.md)). |
| Registro de alimento guarda cópia dos valores nutricionais por 100 g no momento do registro | Corrigir ou atualizar o catálogo não altera dias passados. |
| Quantidade sempre convertida e guardada em gramas (ou ml) além da unidade escolhida | Uma só base de cálculo; regra em [07](07-nutricao-e-macros.md). |
| Datas: `instante` em UTC (ISO 8601) + `data_local` (AAAA-MM-DD) + `fuso` (IANA) | Resolve a virada do dia e viagens; regra em [07](07-nutricao-e-macros.md). |
| IDs em UUID v4 gerados no aparelho | Sem colisão ao importar backup; o mesmo UUID vira o `clientRecordId` no Health Connect. |
| Exclusão lógica (`excluido_em`) e `versao` em todos os dados do usuário | Permite desfazer e propagar edições e exclusões ao Health Connect. |
| Backup em arquivo cifrado, exportado manualmente e lembrado a cada 7 dias e antes de cada atualização do app | Única proteção contra perda do aparelho ou da chave de assinatura ([05](05-seguranca.md)). |
| Backup automático do Android (`allowBackup`) desligado | O banco é cifrado com chave do Keystore, que não vai junto; a cópia automática seria inútil e mandaria dado de saúde para a nuvem. |

## Requisitos

### Entidades

| Entidade | Descrição | Origem |
|---|---|---|
| Alimento | Item com valores por 100 g (ou 100 ml) | Catálogo ou usuário |
| Porção | Medida caseira de um alimento e seu peso em g | Usuário (catálogo, se houver) |
| Refeição | Agrupamento do dia (café, almoço…) com hora | Usuário |
| Registro de alimento | Alimento + quantidade dentro de uma refeição | Usuário |
| Exercício | Item do catálogo ou criado pelo usuário | Catálogo ou usuário |
| Sessão de treino | Um treino com início e fim | Usuário |
| Série | Carga, repetições e tipo dentro de uma sessão | Usuário |
| Medida | Peso ou medida corporal em uma data | Usuário ou Health Connect |
| Meta | Metas de kcal e macros com vigência | Usuário |
| Preferência | Gosto, exclusão ou alergia ligada a alimento, ingrediente, grupo ou termo | Usuário |
| Receita | Receita com ingredientes, porções e tipos de refeição | Usuário (fase 2: importada) |
| Ingrediente de receita | Alimento e gramas dentro de uma receita | Usuário |
| Avaliação de receita | Ação na tela de receitas (quero, agora não, registrada) | Usuário |
| Hábito | Hábito configurado pelo usuário | Usuário |
| Registro de hábito | Valor do hábito em um dia | Usuário, Health Connect ou automático |
| Vínculo Health Connect | Estado de cada registro trocado com o Health Connect | App |

### Esquema inicial (versão 1)

Campos comuns a todas as tabelas do usuário: `id`, `criado_em`, `atualizado_em`, `excluido_em?`, `versao`.

```text
alimento   -- esquema 2
  id, origem ('taco'|'pof'|'off'|'usda'|'usuario'|'receita'), origem_id?, nome, marca?, grupo?,
  base ('100g'|'100ml'), kcal?, proteina_g?, carboidrato_g?, gordura_g?,
  fibra_g?, sodio_mg?, codigo_barras?, favorito (bool),
  conferido (bool)  -- false para base colaborativa até o usuário confirmar (07, regra 5)
  versao_catalogo?
  nome_curto?  -- esquema 8: nome para mostrar ("Ovo cozido"); busca e preferências usam `nome`

porcao
  id, alimento_id, nome, gramas

refeicao
  id, tipo ('cafe'|'almoco'|'lanche'|'jantar'|'ceia'|'outra'),
  instante, data_local, fuso, observacao?

registro_alimento
  id, refeicao_id, alimento_id?, nome, quantidade,
  unidade ('g'|'ml'|'porcao'|'rapido'), porcao_id?, gramas,
  -- registro rápido: sem alimento, gramas = 100 e snapshot = totais digitados
  snapshot { kcal?, proteina_g?, carboidrato_g?, gordura_g? }  -- por 100 g
  energia_estimada (bool)  -- regra em 07

exercicio
  id, origem ('free-exercise-db'|'escalada'|'wger'|'usuario'), origem_id?, nome,
  nome_original? (nome do catálogo: português quando há, senão inglês), tipo ('forca'|'cardio'|'mobilidade'|'atividade'), equipamento?,
  musculos_primarios, musculos_secundarios  -- texto separado por vírgula
  instrucoes?, oculto (bool), descanso_s?, termos_busca, versao_catalogo?
  -- reimportar o catálogo mantém nome, oculto e descanso_s; imagens ainda não entram (09)
  -- origem 'escalada': atividades do app (id 'atividade:<chave>', tipo 'atividade', 09 regra 12),
  --   semeadas pelo código quando a lista muda (app_meta 'catalogo_atividades'); sem mudança de esquema

modelo_treino
  id, nome

item_modelo
  id, modelo_id, exercicio_id, ordem, series_planejadas, reps_alvo?, carga_alvo?
  -- tabela própria para a ordem e a exclusão lógica funcionarem como no resto do banco

sessao_treino
  id, modelo_id?, nome, inicio, fim?, data_local, fuso, observacao?
  -- fim nulo = sessão em andamento; só uma por vez

serie
  id, sessao_id, exercicio_id, ordem, tipo ('aquecimento'|'trabalho'|'falha'),
  carga_kg?, repeticoes?, rpe?, concluida (bool), duracao_s?, distancia_m?
  -- duracao_s e distancia_m: cardio simples (fase 2, esquema 7); nulos na força

medida
  id, tipo ('peso'|'cintura'|'quadril'|'peito'|'braco_d'|'braco_e'|'coxa_d'|'coxa_e'|'gordura_pct'|'outra'),
  valor, unidade ('kg'|'cm'|'%'), instante, data_local, fuso,
  origem ('usuario'|'health_connect'), origem_app?  -- pacote do app que gravou no Health Connect

meta
  id, vigente_desde (data_local), kcal, proteina_g, carboidrato_g, gordura_g,
  tolerancia_pct

preferencia
  id, alvo_tipo ('alimento'|'grupo'|'termo'), alvo, rotulo, tipo ('gosto'|'excluir'|'alergia')
  -- regras em 08; rotulo é o que a tela mostra

receita
  id, origem ('prato_app'|'afrodite'|'usuario'), nome,
  tipos_refeicao  -- texto separado por vírgula: 'cafe','almoco','lanche','jantar','ceia'
  porcoes, peso_g (soma dos ingredientes ou peso final informado),
  kcal?, proteina_g?, carboidrato_g?, gordura_g?   -- da receita inteira; kcal nula = ingrediente sem kcal
  modo_preparo? (um passo por linha), alergenos (texto separado por vírgula),
  estimado (bool), completa (bool), nunca_mostrar (bool), versao_catalogo?
  -- catálogo com id estável (prato:..., afrodite:...); reimportar mantém nunca_mostrar
  -- fica para depois: tempo_preparo_min, foto_caminho, ligação com prato da tabela e inspiração

ingrediente_receita
  id, receita_id, alimento_id?, descricao, gramas, ordem
  -- alimento_id sem chave estrangeira: o afrodite cita usda:N, que não está em alimento

avaliacao_receita
  id, receita_id, tipo_refeicao, acao ('quero'|'agora_nao'|'registrada'),
  instante, data_local

habito
  id, nome, icone?, tipo ('quantidade'|'duracao'|'sim_nao'), unidade?,
  meta?, direcao ('no_minimo'|'no_maximo'), frequencia ('diaria'|'dias_semana'|'vezes_semana'),
  dias_semana[]?, vezes_semana?, fonte ('manual'|'health_connect'|'automatico'),
  modelo? ('agua'|'sono'|'passos'|'dieta_registrada'|'dentro_meta'|'treino'),
  arquivado_em?    -- regras em 13

registro_habito
  id, habito_id, data_local, valor (quantidade em unidade, minutos ou 1),
  meta_vigente?, origem ('usuario'|'health_connect'), instante, fuso
  -- vários registros no mesmo dia somam; hábito automático não grava registro
  -- (o dia é calculado dos dados de origem, doc 13)

vinculo_hc
  entidade ('refeicao'|'sessao_treino'|'medida'|'registro_habito'), registro_id,
  hc_id?, versao_enviada, estado ('pendente'|'enviado'|'erro'|'importado'),
  ultimo_erro?, atualizado_em

app_meta
  chave, valor   -- versao_esquema, ultimo_backup_em, catalogo_taco (versão),
                 -- hc_ultima_leitura_em, perfil (JSON dos dados do corpo, doc 07;
                 -- entra no backup), tema (sistema|claro|escuro; fica no aparelho),
                 -- bloqueio_min (1|5|15|desligado; fica no aparelho)
```

Índices principais: `refeicao.data_local`, `registro_alimento.refeicao_id`, `sessao_treino.data_local`, `serie.sessao_id`, `serie.exercicio_id`, `item_modelo.modelo_id`, `exercicio.nome`, `medida.[tipo+data_local]`, `alimento.nome`, `meta.vigente_desde`, `receita.nome`, `ingrediente_receita.receita_id`, `avaliacao_receita.[receita_id+tipo_refeicao+data_local]`, `registro_habito.[habito_id+data_local]`, `vinculo_hc.[entidade+registro_id]` (único), `vinculo_hc.hc_id` (único quando presente).

### Onde cada dado fica

| Dado | Onde fica | Sai do aparelho? |
|---|---|---|
| Dados do usuário (tabelas acima) | Banco cifrado no armazenamento interno do app | Só no arquivo de backup cifrado, por ação do usuário |
| Peso, % de gordura, água, resumo de refeições e de treinos (escritos); sono e passos (lidos) | Banco do app **e** Health Connect | O Health Connect é local ao aparelho; outros apps só leem com permissão concedida pelo usuário ([05](05-seguranca.md)) |
| Catálogos | Arquivos no APK, importados para o banco | Não |
| Produtos consultados em bases externas (fase 2) | Copiados para `alimento` com `origem` e `origem_id` | Só o termo de busca ou código de barras é enviado |
| Chave do banco | Android Keystore, via `flutter_secure_storage` | Não |
| Senha do backup | Não é armazenada | — |

### Backup e restauração

1. Exportação gera um arquivo cifrado com a senha do usuário (algoritmo em [05](05-seguranca.md)), contendo todas as tabelas do usuário, `versao_esquema` e data. O usuário escolhe onde salvar (pasta do aparelho, nuvem pessoal) pelo seletor de arquivos do sistema.
2. O app guarda `ultimo_backup_em` só depois que o arquivo foi salvo fora do app (salvamento cancelado e cópia interna da restauração não contam) e mostra a data em Ajustes, Backup. Sem lembrete no Início: o usuário recusou em 02/12/2026.
3. Importação: decifra, valida a estrutura e a versão, mostra um resumo (quantidade de registros, período) e só então substitui os dados, dentro de uma transação. Falha em qualquer etapa mantém os dados atuais.
4. Antes de substituir, o app gera automaticamente um backup do estado atual.
5. Depois de restaurar, os vínculos com o Health Connect são marcados como `pendente` e reenviados com o mesmo `clientRecordId`, sem duplicar.
6. Restauração testada em cada release, inclusive em aparelho recém-formatado (critério 4 em [01](01-visao-e-product-blueprint.md)).

### Exportação legível

- CSV do diário (uma linha por registro de alimento, com data_local, refeição, alimento, gramas, kcal e macros calculados).
- CSV de séries e de medidas.
- Exportação legível sai sem cifra, com aviso antes de salvar.
- Como está no app (passo 6): Ajustes > Exportar CSV, com tipo (diário, séries, medidas) e período (28 dias, 3 meses, 1 ano, tudo). Formato para planilha em português: `;` entre campos, vírgula decimal, UTF-8 com BOM, CRLF, aspas só em campo com `;`, aspas ou quebra de linha. Só registros não excluídos; séries só de sessões finalizadas, com `duracao_min` e `distancia_km` para o cardio. Código em `lib/dados/exportacao.dart`, teste em `test/exportacao_test.dart`.

### Versionamento do esquema

- `versao_esquema` inteira, começando em 1, gerenciada pelo drift (`schemaVersion`). Esquema 1: medidas, vínculos com o Health Connect, app_meta. Esquema 2: alimentos e porções. Esquema 3: `termos_busca` em alimentos, metas, refeições e registros de alimento. Esquema 4: exercícios, modelos de treino e seus itens, sessões e séries. Esquema 5: receitas, ingredientes de receita, preferências e avaliações de receita. Esquema 6: hábitos e registros de hábito. Esquema 7: `duracao_s` e `distancia_m` em séries. Esquema 8: `nome_curto` em alimentos. Snapshots em `drift_schemas/`, teste em `test/migracoes_test.dart`.
- Cada mudança cria uma nova versão com função de migração; migrações só avançam.
- O drift gera snapshots do esquema por versão; cada migração tem teste com dados da versão anterior.
- Backup carrega a versão; importar backup antigo roda as migrações em sequência. Backup de versão mais nova que o app é recusado com mensagem clara.
- Backup automático antes de rodar migração em atualização do app.

## Fora de escopo

- Fotos de progresso. Foto de receita é opcional e fica no armazenamento interno do app, fora do banco e fora do backup no MVP.
- Histórico de versões de cada registro (auditoria).
- Backup automático para nuvem e sincronização entre aparelhos.
- Medidas corporais além de peso e % de gordura no Health Connect.

## Em aberto

- Lista de tipos de medida corporal é suposição; pode virar editável.
- Formato do arquivo de backup: JSON cifrado (assumido) ou cópia do arquivo SQLite cifrado com a senha do backup. JSON é mais fácil de validar e migrar.

## Fontes

- drift (migrações e snapshots de esquema): https://github.com/simolus3/drift
- `sqlite3.dart` (banco cifrado em plataformas nativas): https://github.com/simolus3/sqlite3.dart
- Plugin `health` (`clientRecordId`, `clientRecordVersion`, exclusão por `clientRecordId`): https://github.com/carp-dk/carp-health-flutter
- Formato de exercícios do free-exercise-db: https://github.com/yuhonas/free-exercise-db
