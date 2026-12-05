# 10 · Roadmap

## Objetivo

Definir as fases do protótipo até a versão completa e o critério objetivo para passar de uma fase à seguinte. O conteúdo de cada função está em [06](06-funcionalidades.md).

## Decisões

| Decisão | Motivo |
|---|---|
| Fase 0 de validação técnica antes do MVP | Três riscos podem mudar a arquitetura: banco cifrado no Flutter (tamanho e desempenho), comportamento do Health Connect no aparelho do usuário e qualidade da importação da TACO. |
| Avançar de fase só com uso real, não só com código pronto | O app é para uso diário; o critério é o usuário usar. |
| Sem datas | Projeto pessoal; o ritmo depende do tempo disponível. Critérios substituem prazos. |

## Requisitos

### Fase 0: validação técnica

Entregas:
- App Flutter mínimo, assinado e instalado pelo APK no celular do usuário, gravando e lendo do banco cifrado offline.
- Escrita e leitura de peso no Health Connect, com edição e exclusão sem duplicar.
- Chave de assinatura gerada e com cópia de segurança em dois lugares.
- Script de importação da TACO e do free-exercise-db para JSON versionado, da tabela do IBGE/POF 2008-2009 (pratos), e do afrodite.json para o catálogo de inspiração com ligação automática aos pratos ([08](08-sugestoes-e-preferencias.md)).
- Leitura de código de barras com Open Food Facts em 20 produtos comprados pelo usuário, anotando quantos vêm com kcal e macros completos.
- Conferência de 20 alimentos da TACO contra o PDF ([07](07-nutricao-e-macros.md)).
- Protótipo do backup cifrado (exportar, apagar, importar).

Critério para avançar:
- Dados sobrevivem a reinicialização do aparelho e a uma atualização do APK assinado com a mesma chave.
- Peso escrito pelo app aparece no Health Connect; editar e excluir no app reflete lá sem duplicar; peso gravado manualmente no app Health Connect é importado uma vez.
- 20 de 20 alimentos conferidos sem divergência (ou divergências explicadas e corrigidas).
- Restauração do backup funciona com senha correta e falha com senha errada.

### Fase 1: MVP

Entregas: todas as funções marcadas **MVP** em [06](06-funcionalidades.md). Ordem de construção sugerida, para ter uso real cedo: (1) metas, diário e Início; (2) treino; (3) preferências e receitas com deslizar; (4) hábitos; (5) Health Connect completo; (6) Progresso e backup.

Critério para avançar:
- Todos os critérios de aceite de [01](01-visao-e-product-blueprint.md) aprovados.
- 4 semanas seguidas de uso com registro de dieta em pelo menos 80% dos dias.
- Aba Receitas com pelo menos 15 cartas por tipo de refeição usado, entre pratos e receitas próprias (suposição; ver [08](08-sugestoes-e-preferencias.md)), e a aba Receitas usada em pelo menos metade dos dias.
- Ao menos um hábito acompanhado em 4 semanas seguidas.
- Nenhuma perda de dados no período.
- Lista de atritos anotada pelo usuário (o que demorou, o que faltou) revisada para priorizar a fase 2.

### Fase 2: reduzir atrito

Entregas (ordem sugerida, ajustável pela lista de atritos):
1. Leitura de rótulo por foto (reconhecimento de texto no aparelho) para cadastrar produto que o Open Food Facts não tem. **Feito** (02/12/2026): botões no formulário do rótulo; regras em [06](06-funcionalidades.md), leitor em `lib/dominio/rotulo.dart`.
2. Bloqueio do app por biometria ([05](05-seguranca.md)). **Feito** (02/12/2026): Ajustes > "Bloquear o app", com digital, rosto ou senha do aparelho.
3. Cardio simples. **Feito** (02/12/2026): duração e distância nas séries de exercício de cardio ([09](09-exercicios-e-progresso.md), regra 11). Ampliado em 05/12/2026, a pedido do usuário, para esportes e atividades por tempo (judô, natação, "1 h de academia"; regra 12).
4. Busca na USDA.
5. Importação de receitas do TheMealDB ([12](12-bibliotecas-e-bases-de-dados.md)).

Critério para avançar:
- Tempo médio de registro de refeição nova (não repetida) ≤ 30 s (suposição de meta).
- 8 semanas de uso contínuo.
- Backup restaurado com sucesso pelo menos uma vez a partir de arquivo real.

### Fase 3: versão completa

Itens "Depois" de [06](06-funcionalidades.md), escolhidos conforme uso: metas por dia de treino/descanso, progressão automática, calculadora de anilhas, micronutrientes, fotos de progresso cifradas, lembretes. Leitura de treinos de relógio e de histórico antigo no Health Connect entra aqui, se houver aparelhos.

Não há critério de saída: a fase 3 é evolução contínua.

## Fora de escopo

- Publicação em loja, monetização e múltiplos usuários em qualquer fase.
- Sincronização entre aparelhos: o app roda em um único aparelho (confirmado em 02/12/2026).
- Datas e estimativas de esforço.

## Em aberto

- A ordem da fase 2 depende da lista de atritos da fase 1.

## Fontes

Documento de planejamento interno; depende de [01](01-visao-e-product-blueprint.md), [02](02-arquitetura.md) e [06](06-funcionalidades.md).
