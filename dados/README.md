# Dados do Escalada

Base de alimentos e pratos pronta para importar no build do app. Gerada em 02/12/2026 pelos scripts de `scripts/`; nenhum valor nutricional foi digitado à mão.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `alimentos_taco.json` | 597 alimentos da TACO 4ª ed. (NEPA/UNICAMP, 2011), por 100 g: kcal, proteína, carboidrato, gordura, fibra, sódio, grupo, qualificadores de dado ausente, alérgenos e, nos 32 preparados, o protocolo de preparo da TACO (modo de preparo real). |
| `alimentos_nomes_curtos.json` | Nome curto para mostrar de 248 alimentos comuns da TACO ("Ovo cozido" no lugar de "Ovo, de galinha, inteiro, cozido/10minutos"), escrito à mão. O nome da TACO continua no banco: a busca, as preferências e a alergia comparam com ele, e a folha de quantidade o mostra embaixo. Ao editar, aumente `Catalogo.versao`. Teste em `test/busca_alimentos_test.dart`. |
| `pratos_app.json` | 98 pratos do dia a dia montados para o app: ingredientes em gramas da TACO, totais por porção e por 100 g, tipos de refeição e alérgenos. |
| `pratos_app.csv` | Mesmos pratos em planilha, para conferir. |
| `medidas_caseiras.csv` / `.json` | Tabela de conversão de medidas caseiras para gramas: 207 ingredientes, 1.142 linhas, cada uma com a fonte do peso. |
| `medidas_conferencia.csv` | Comparação da tabela com 680 pesos declarados nas próprias receitas do afrodite. |
| `alimentos_usda_complemento.json` | Macros por 100 g da USDA SR28 para 89 ingredientes que a TACO não tem (leite fluido, queijos importados, ervas, bebidas, frutas secas e outros). |
| `receitas_afrodite_calculadas.json` | 585 receitas do afrodite com macros estimados (424 completas, 161 parciais), alérgenos, tipo de refeição e o modo de preparo do afrodite.json (`modo_preparo`, 546 com texto; numeração dos passos retirada). |
| `exercicios.json` | 876 exercícios do free-exercise-db (Unlicense) com músculos, equipamento, categoria, força, nível e mecânica traduzidos; nome e instruções em inglês (o nome em português vem de `exercicios_pt.json`). Versão = SHA-256 do arquivo de origem. Gerado por `scripts/importar_exercicios.py` (teste em `scripts/test_importar_exercicios.py`). As imagens não estão aqui: ficam para a fase 1, quando o catálogo entra no app. |
| `exercicios_pt.json` | Nome em português e sinônimos de academia de 246 exercícios comuns de `exercicios.json` (chave = `origem_id`), escrito à mão. O primeiro nome é o mostrado; os outros só entram na busca. Ao editar, aumente `Catalogo.versaoExercicios`. Teste em `test/treinos_test.dart`. |
| `scripts/` | `norm_taco.py` (normaliza a TACO), `pratos_spec.py` (lista de pratos e gramas), `build_base.py` (calcula pratos e alérgenos), `validar.py` (conferências). |

Fonte dos valores: TACO 4ª ed. revisada e ampliada, NEPA/UNICAMP, 2011, "reprodução parcial ou total permitida, desde que citada a fonte", via conversão em JSON de https://github.com/IgorFZ/taco-br.

## Pratos por tipo de refeição

Café 27, almoço 46, lanche 39, jantar 43, ceia 18 (um prato pode ter mais de um tipo). Por porção: de 101 a 921 kcal, mediana 304 kcal.

## Regras aplicadas

- Símbolos da TACO: "Tr" vira 0; "NA" em kcal, macros e fibra vira 0 (o componente não existe, como a proteína do óleo); célula em branco, "*" e "NA" em outros nutrientes viram `null` com o motivo em `qualificadores` ([07](../docs/07-nutricao-e-macros.md)).
- Alimentos ainda sem kcal ou macros na TACO (em reavaliação): leite de vaca integral, leite desnatado UHT, iogurte sabor abacaxi, coco verde; aguardente sem macros. Pratos com leite usam leite em pó integral reconstituído com água.
- Pratos: `total = Σ valor_por_100 g × gramas ÷ 100`. Os ingredientes são pesados já prontos (arroz cozido, frango grelhado), então o peso do prato é a soma dos pesos. Exceção: "Macarrão com carne moída", com macarrão pesado cru; esse prato tem valores só por porção.
- As porções são escolha do app para um prato médio. Na tela de receitas a porção é recalculada pelo alvo da refeição ([08](../docs/08-sugestoes-e-preferencias.md)).
- Alérgenos (glúten, leite, ovo, amendoim, castanhas, peixe, crustáceos, soja) marcados por palavra-chave na descrição e, nos preparados, no protocolo da TACO, com 10 falsos positivos retirados à mão (couve-manteiga, farinha de mandioca torrada, pão de queijo, tofu e outros). A marcação é automática e pode deixar passar alérgenos: o filtro de alergia também bloqueia por nome e o app pede para conferir o rótulo.

## Conferências feitas

- Valores copiados: 0 divergências em 2.985 valores (597 alimentos × 5 nutrientes) entre o arquivo do app e o JSON de origem.
- Recálculo independente de 15 pratos sorteados direto do JSON de origem: maior diferença 0,005.
- kcal de cada prato contra 4 × P + 4 × C + 9 × G: nenhum prato com diferença acima de 15%.
- Não feito: conferência de 20 alimentos contra o PDF oficial da TACO (o PDF do gov.br não abriu deste ambiente). Fica para a fase 0 ([10](../docs/10-roadmap.md)).

## Medidas caseiras e receitas do afrodite

Pedido do usuário (02/12/2026): os dados precisam ser bons o suficiente, sem precisão extrema, e o que faltar pode vir da internet.

**Tabela de conversão.** São 207 ingredientes e 1.142 linhas.
- Volume das medidas: xícara 240 ml, colher de sopa 15 ml, de sobremesa 10 ml, de chá 5 ml, de café 2,5 ml, xícara de café 50 ml (POF), copo americano 190 ml (conferido de forma indireta pela POF) e copo de requeijão 240 ml (POF).
- Densidade (g/ml) e peso por unidade (dente, fatia, folha, maço, lata, unidade média): USDA SR28, domínio público.
- Pesos da POF/IBGE 2008-2009 (Tabela de Medidas Referidas): lata de leite condensado, fatias de queijo e de pão, pão francês, queijo coalho.
- Pesos de embalagem conferidos em lojas online em 02/12/2026: gelatina Royal 25 g (sem sabor, 24 g com 2 envelopes), milho verde em lata 170 g drenado, creme de leite em caixinha 200 g, tablete de caldo 9,5 g (caixa de 57 g com 6), fermento biológico seco 10 g, massa folhada 300 g, biscoito maisena 200 g e tomate pelado em lata 400 g.
- 45 linhas são **estimativa do app**, marcadas assim no campo `fonte`. Exemplos: cabeça de alho 40 g, maço de ervas 50 g, fio de azeite 5 ml, tira ou rodela 10 g, garrafa 750 ml.

**Conferência.** Comparei 680 pares em que a própria receita do afrodite traz o peso e a medida juntos. Desses, 572 caem em combinações ingrediente/medida com mediana dentro de ±15% da tabela ([`medidas_conferencia.csv`](medidas_conferencia.csv)). Os maiores desvios são chocolate em pó (+26%), farinha em colher de sopa (+26%) e requeijão em colher (+70%, colher cheia).

**Regras do cálculo:**
1. Um peso declarado na linha, como "(50 g)", vale mais que a tabela.
2. "A gosto" e "pitada" contam 0 g.
3. Ingrediente citado sem quantidade, como "Farinha de trigo para empanar", conta 0 g e fica listado em `itens_sem_quantidade_contados_zero`.
4. "Colher" sem tipo vira colher de sopa, e "copo" sem tipo vira 240 ml. Isso fica marcado em `medidas_assumidas`.
5. Linha de unidade com mais de 1,5 kg é descartada como erro de leitura.
6. **Receita parcial** é aceita quando pelo menos 80% das linhas com quantidade foram calculadas, quando nenhuma linha que faltou pesa mais de 10% do total e quando no máximo uma linha sem peso conhecido ficou de fora. As linhas que faltaram ficam em `linhas_nao_calculadas`, e o campo `completa` diz se a receita fechou.
7. Tipo de refeição: primeiro pelas palavras do nome. Se não houver, pelos ingredientes (doce sem proteína vira lanche; carne, peixe, massa ou arroz vira almoço/jantar), com marca em `tipos_pelos_ingredientes`.

**Resultado.** O afrodite tem 8.183 receitas, mas só 933 trazem 3 ou mais linhas de ingrediente; as demais vêm sem lista. Dessas 933, **585 têm macros**: 424 completas e 161 parciais. Por tipo de refeição ficaram lanche 284, almoço 213, jantar 213 e café 47; 81 ficaram sem tipo (molhos, petiscos e bebidas, para o usuário classificar). As outras 348 param em ingrediente ou unidade raros (língua, mocotó, peru inteiro, kani) ou ficaram abaixo do limite de cobertura.

## Para regerar

```
python3 scripts/norm_taco.py taco4.json alimentos_taco.json
python3 scripts/build_base.py alimentos_taco.json taco4.json scripts/pratos_spec.py pratos_app.json
python3 scripts/validar.py taco4.json alimentos_taco.json pratos_app.json
python3 scripts/build_medidas.py scripts/medidas_spec.py <pasta USDA SR28>  # lê também scripts/medidas_extra.py; alimentos_taco.json afrodite.json .
python3 scripts/adicionar_preparo.py afrodite.json receitas_afrodite_calculadas.json
```

USDA SR28 (WEIGHT.txt, FOOD_DES.txt, NUT_DATA.txt) copiada de https://github.com/maxsu/USDA-SR28. A planilha da POF de medidas referidas está em https://github.com/brolesi/taco (`data/processed/pof/pof_medidas_caseiras.csv`, gerada do arquivo oficial do IBGE `tabelamedidas_bd.zip`).

Para incluir um prato, acrescente uma linha em `pratos_spec.py` com nome, tipos de refeição e `{id_TACO: gramas}`.
