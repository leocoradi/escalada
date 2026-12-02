import json, random, sys
raw = {x["id"]: x for x in json.load(open(sys.argv[1]))["alimentos"]}
alim = json.load(open(sys.argv[2]))["alimentos"]; pr = json.load(open(sys.argv[3]))["pratos"]
M = {"energia_kcal":"energia_kcal","proteina_g":"proteina_g","carboidrato_g":"carboidrato_g","gordura_g":"lipideos_g","fibra_g":"fibra_alimentar_g"}
dif = 0
for a in alim:
    r = raw[a["origem_id"]]["composicao_centesimal"]
    for k, f in M.items():
        if r[f] is not None and a[k] != r[f]: dif += 1
print("valores numéricos divergentes da fonte JSON:", dif, "de", len(alim)*len(M))
random.seed(7); amostra = random.sample(pr, 15); erro_max = 0
for p in amostra:
    for k, f in M.items():
        s = sum((raw[int(i["alimento_id"].split(":")[1])]["composicao_centesimal"][f] or 0) * i["gramas"] / 100 for i in p["ingredientes"] if i["alimento_id"])
        erro_max = max(erro_max, abs(s - p["por_porcao"][k]))
print("recálculo independente de 15 pratos: maior diferença", round(erro_max, 3))
kc = sorted(p["por_porcao"]["energia_kcal"] for p in pr)
print("kcal por porção: min", round(kc[0]), "mediana", round(kc[len(kc)//2]), "max", round(kc[-1]))
print("faixa >900 kcal:", [(p["nome"], round(p["por_porcao"]["energia_kcal"])) for p in pr if p["por_porcao"]["energia_kcal"] > 900])
print("<120 kcal:", [(p["nome"], round(p["por_porcao"]["energia_kcal"])) for p in pr if p["por_porcao"]["energia_kcal"] < 120])
