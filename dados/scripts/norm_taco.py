import json, sys, unicodedata
src, out = sys.argv[1], sys.argv[2]
d = json.load(open(src))
CAMPOS = [("energia_kcal","composicao_centesimal","energia_kcal"),
          ("proteina_g","composicao_centesimal","proteina_g"),
          ("carboidrato_g","composicao_centesimal","carboidrato_g"),
          ("gordura_g","composicao_centesimal","lipideos_g"),
          ("fibra_g","composicao_centesimal","fibra_alimentar_g"),
          ("sodio_mg","minerais","sodio_mg")]
def slug(s):
    s = unicodedata.normalize("NFKD", s).encode("ascii","ignore").decode().lower()
    return "".join(c if c.isalnum() else " " for c in s).split()
res = []
for a in d["alimentos"]:
    q = a.get("qualificadores") or {}
    r = {"id": f"taco:{a['id']}", "origem": "taco", "origem_id": a["id"],
         "versao_catalogo": "TACO 4a ed. 2011", "descricao": a["descricao"],
         "grupo": a["grupo"], "base": "100 g", "unidade_base": "g"}
    obs = {}
    for k, sec, f in CAMPOS:
        v = (a.get(sec) or {}).get(f)
        motivo = q.get(f)
        if v is None and motivo == "TRACO":
            v = 0.0  # regra 07: Tr -> 0
        if v is None and motivo == "NAO_APLICAVEL" and k != "sodio_mg":
            v = 0.0  # NA em macro/kcal = componente ausente (ex.: proteína do óleo, kcal do sal)
        r[k] = v
        if v is None and motivo:
            obs[k] = motivo
        elif motivo == "TRACO":
            obs[k] = "TRACO"
    r["qualificadores"] = obs
    r["energia_estimada"] = False
    if r["energia_kcal"] is None and None not in (r["proteina_g"], r["carboidrato_g"], r["gordura_g"]):
        r["energia_kcal"] = round(4*r["proteina_g"]+4*r["carboidrato_g"]+9*r["gordura_g"], 1)
        r["energia_estimada"] = True
    r["incompleto"] = any(r[k] is None for k in ("energia_kcal","proteina_g","carboidrato_g","gordura_g"))
    r["termos_busca"] = slug(a["descricao"])
    res.append(r)
meta = {"fonte": "Tabela Brasileira de Composição de Alimentos (TACO), 4ª ed. revisada e ampliada, NEPA/UNICAMP, 2011",
        "licenca_fonte": "Reprodução parcial ou total permitida, desde que citada a fonte",
        "conversao_json": "https://github.com/IgorFZ/taco-br (data/taco4.json)",
        "regras": "Tr->0; NA em kcal/macros/fibra->0; NA em outros, em branco e * -> null com motivo em qualificadores; kcal 4/4/9 só quando a fonte não traz kcal (energia_estimada=true)",
        "total": len(res)}
json.dump({"metadados": meta, "alimentos": res}, open(out,"w"), ensure_ascii=False, indent=1)
print(len(res), sum(r["energia_estimada"] for r in res), sum(r["incompleto"] for r in res))
print([ (r["descricao"], r["qualificadores"]) for r in res if r["incompleto"]][:40])
