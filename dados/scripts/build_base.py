import json, re, sys, importlib.util, unicodedata
alim_path, taco_raw, spec_path, out_pratos = sys.argv[1:5]
spec = importlib.util.spec_from_file_location("spec", spec_path); S = importlib.util.module_from_spec(spec); spec.loader.exec_module(S)
base = json.load(open(alim_path)); A = {a["origem_id"]: a for a in base["alimentos"]}
raw = {x["id"]: x for x in json.load(open(taco_raw))["alimentos"]}

ALERG = {
 "gluten": r"trigo|farinha de rosca|\bp[aã]o\b|p[aã]es|macarr[aã]o|espaguete|lasanha|massa de trigo|aveia|centeio|cevada|quibe\b|triguilho|shoyu|molho de soja|biscoito|\bbolos?\b|pastel|coxinha|croquete|empada|torrada|milanesa|nhoque|farinha l[aá]ctea|cereais, mistura|yakisoba",
 "leite": r"leite(?! de coco)(?!, de coco)|queijo|manteiga|requeij[aã]o|iogurte|\bnata\b|petit suisse|bebida l[aá]ctea|chantilly|doce de leite|capuccino|omelete, de queijo",
 "ovo": r"\bovos?\b|\bgemas?\b|\bclaras?\b|maionese|omelete|quindim",
 "amendoim": r"amendoim|pa[cç]oca|p[eé]-de-moleque",
 "castanhas": r"castanha|am[eê]ndoa|\bnoz\b|\bnozes\b|avel[aã]|pistache",
 "peixe": r"peixe|bacalhau|sardinha|atum|pescad|merluza|ca[cç][aã]o|abadejo|corimb|corvina|dourada de [aá]gua|lambari|manjuba|pintado|porquinho|salm[aã]o|tucunar|\bbadejo",
 "crustaceos": r"camar[aã]o|caranguejo|\bsiri\b|lagosta",
 "soja": r"\bsoja\b|shoyu|tofu",
}
# Falsos positivos da busca por palavra (conferidos pela descrição): id TACO -> alérgenos a retirar
FALSOS = {115: ["leite"], 116: ["leite"], 122: ["gluten"], 196: ["gluten"], 140: ["gluten"], 141: ["gluten"],
          99: ["gluten"], 584: ["leite"], 587: ["gluten"], 588: ["gluten"]}
def norm(s): return unicodedata.normalize("NFC", s.lower())
def alergenos(texto): return sorted(k for k, rx in ALERG.items() if re.search(rx, norm(texto)))

for i, a in A.items():
    txt = a["descricao"]
    prot = (raw[i].get("protocolo_preparo") or {}).get("texto")
    if a["grupo"] == "Alimentos preparados" and prot:
        a["protocolo_preparo"] = prot
        txt += " " + prot
    a["alergenos"] = [x for x in alergenos(txt) if x not in FALSOS.get(i, [])]
base["metadados"]["alergenos"] = ("Marcados por palavra-chave na descrição e, nos preparados, no protocolo de preparo da TACO. "
    "Detecção automática e incompleta: alergia deve bloquear também por nome e exclusões do usuário (doc 08).")
json.dump(base, open(alim_path, "w"), ensure_ascii=False, indent=1)

N = ["energia_kcal","proteina_g","carboidrato_g","gordura_g","fibra_g","sodio_mg"]
def slug(s): return "-".join(unicodedata.normalize("NFKD", s).encode("ascii","ignore").decode().lower().replace(",", "").split())
pratos, erros = [], []
for nome, tipos, ings in S.P:
    tot = {n: 0.0 for n in N}; faltas = set(); sem_dado = set(); peso = 0.0; itens = []; alg = set()
    for k, g in ings.items():
        assert g > 0, (nome, k)
        peso += g
        if k == "agua":
            itens.append({"alimento_id": None, "descricao": "Água", "gramas": g}); continue
        a = A[k]; itens.append({"alimento_id": a["id"], "descricao": a["descricao"], "gramas": g})
        alg |= set(a["alergenos"])
        for n in N:
            if a[n] is None: (faltas if n in N[:4] else sem_dado).add(f"{a['descricao']}: {n}")
            else: tot[n] += a[n] * g / 100
    crus = [k for k in ings if k in S.CRUS_QUE_COZINHAM]
    p = {"id": "prato:" + slug(nome), "nome": nome, "origem": "prato_app", "tipos_refeicao": tipos,
         "porcoes": 1, "ingredientes": itens, "peso_ingredientes_g": peso,
         "peso_final_conhecido": not crus,
         "por_porcao": {n: round(v, 2) for n, v in tot.items()},
         "por_100g": ({n: round(v / peso * 100, 2) for n, v in tot.items()} if not crus else None),
         "alergenos": sorted(alg), "incompleto": sorted(faltas), "sem_dado": sorted(sem_dado),
         "inspiracao_id": None}
    # checagens
    c = tot; at = 4*c["proteina_g"] + 4*c["carboidrato_g"] + 9*c["gordura_g"]
    if c["energia_kcal"] and abs(at - c["energia_kcal"]) / c["energia_kcal"] > 0.15:
        erros.append(f"{nome}: kcal {c['energia_kcal']:.0f} vs 4/4/9 {at:.0f}")
    pratos.append(p)
ids = [p["id"] for p in pratos]; assert len(ids) == len(set(ids)), "id duplicado"
meta = {"descricao": "Pratos montados escritos para o app: combinações e porções definidas pelo app; valores nutricionais calculados por script a partir da TACO 4ª ed. (2011). Não são receitas publicadas pela TACO.",
        "calculo": "soma de valor_por_100g × gramas / 100 de cada ingrediente (doc 07); por_100g = total ÷ soma dos pesos × 100; nulo quando há ingrediente pesado cru que muda de peso ao cozinhar",
        "agua": "ingrediente 'Água' conta 0 em todos os nutrientes (leite reconstituído a partir do leite em pó, porque o leite fluido da TACO está em reavaliação)",
        "total": len(pratos)}
json.dump({"metadados": meta, "pratos": pratos}, open(out_pratos, "w"), ensure_ascii=False, indent=1)
from collections import Counter
print("pratos", len(pratos), Counter(t for p in pratos for t in p["tipos_refeicao"]))
print("incompletos", [(p["nome"], p["incompleto"]) for p in pratos if p["incompleto"]], "sem_dado", sum(bool(p["sem_dado"]) for p in pratos))
print(Counter(a for p in pratos for a in p["alergenos"]))
print("alerta 4/4/9:", erros)
print("preparados TACO usados:", len({i["alimento_id"] for p in pratos for i in p["ingredientes"] if i["alimento_id"] and 525 <= int(i["alimento_id"].split(":")[1]) <= 556}))
for p in pratos[:3] + pratos[30:32]: print(p["nome"], p["peso_ingredientes_g"], {k: round(v) for k, v in p["por_porcao"].items()}, p["alergenos"])
