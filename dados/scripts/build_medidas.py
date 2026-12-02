import json, re, sys, csv, importlib.util, collections, unicodedata
spec_p, usda_dir, taco_p, afro_p, outdir = sys.argv[1:6]
sp = importlib.util.spec_from_file_location("m", spec_p); M = importlib.util.module_from_spec(sp); sp.loader.exec_module(M)
def rd(f): return [[c.strip('~') for c in l.rstrip('\r\n').split('^')] for l in open(f, encoding='latin-1')]
W = collections.defaultdict(dict)
for r in rd(f"{usda_dir}/WEIGHT.txt"): W[r[0]][f"{r[2]} {r[3]}"] = float(r[4])
FD = {r[0]: r[2] for r in rd(f"{usda_dir}/FOOD_DES.txt")}
TACO = {a["id"]: a for a in json.load(open(taco_p))["alimentos"]}
# complemento USDA (macros por 100 g) só para os itens usados
_xs = importlib.util.spec_from_file_location("x0", spec_p.replace("medidas_spec.py", "medidas_extra.py")); _XM = importlib.util.module_from_spec(_xs); _xs.loader.exec_module(_XM)
need = {a.split(":")[1] for _, _, a, _, _ in list(M.I) + list(_XM.X) if a and a.startswith("usda:")}
NUT = {"208": "energia_kcal", "203": "proteina_g", "205": "carboidrato_g", "204": "gordura_g", "291": "fibra_g", "307": "sodio_mg"}
US = {n: {"id": f"usda:{n}", "origem": "usda", "origem_id": n, "versao_catalogo": "USDA SR28", "descricao": FD[n], **{v: None for v in NUT.values()}} for n in need}
for l in open(f"{usda_dir}/NUT_DATA.txt", encoding='latin-1'):
    c = l.split('^'); n = c[0].strip('~'); k = c[1].strip('~')
    if n in US and k in NUT: US[n][NUT[k]] = float(c[2])
ALIM = {**TACO, **{v["id"]: v for v in US.values()}}
def sem_acento(x): return unicodedata.normalize("NFKD", x).encode("ascii", "ignore").decode().lower()
STOP = {"de", "do", "da", "com", "sem", "e", "em", "tipo", "inteiro", "inteira", "fresco", "fresca"}
# correspondência automática por nome com a TACO (só para ingredientes pesados em g/kg ou unidade conhecida)
TACO_IDX = []
for a in TACO.values():
    segs = [sem_acento(x).strip() for x in a["descricao"].split(",")]
    chave = [w for w in re.findall(r"[a-z]+", " ".join(segs[:2])) if w not in STOP and len(w) > 2]
    TACO_IDX.append((chave, a))
def taco_auto(t):
    ws = set(re.findall(r"[a-z]+", sem_acento(t)))
    best = None
    for chave, a in TACO_IDX:
        if chave and all(w in ws or (w.endswith("s") and w[:-1] in ws) or (w + "s") in ws for w in chave):
            st = lambda w: re.sub(r"(os|as|o|a|s)$", "", w)
            wst = {st(w) for w in ws}
            todas = [st(w) for w in re.findall(r"[a-z]+", sem_acento(a["descricao"])) if len(w) > 1]
            sc = (len(chave), sum(w in wst for w in todas) - 0.5 * sum(w not in wst and w not in ("cru",) for w in todas), "cru" in todas)
            if best is None or sc > best[0]: best = (sc, a)
    return best[1] if best and best[0][0] >= 2 else None

ING = []; linhas = []
for chave, rx, alim, dens, unids in M.I:
    gml, fonte_d = None, None
    if isinstance(dens, tuple):
        ndb, med, ml = dens; g = W[ndb][med]; gml = g / ml
        fonte_d = f"USDA SR28 {ndb} ({FD[ndb]}): {med} = {g:g} g"
    elif isinstance(dens, (int, float)):
        gml = float(dens); fonte_d = "líquido de base aquosa: 1 g/ml"
    ING.append({"chave": chave, "regex": rx, "alimento_id": alim, "g_por_ml": gml, "fonte_densidade": fonte_d, "unidades": unids})
    for med in ["xicara", "colher_sopa", "colher_sobremesa", "colher_cha", "colher_cafe", "copo_americano"]:
        if gml: linhas.append([chave, alim or "", med, M.MEDIDAS_ML[med], round(gml * M.MEDIDAS_ML[med], 1), fonte_d])
    for med, (g, f) in unids.items(): linhas.append([chave, alim or "", med, "", g, f])
xs = importlib.util.spec_from_file_location("x", spec_p.replace("medidas_spec.py", "medidas_extra.py")); XM = importlib.util.module_from_spec(xs); xs.loader.exec_module(XM)
VOL = [("1 cup", 236.6), ("1 tbsp", 14.79), ("1 tablespoon", 14.79), ("1 tsp", 4.93), ("1 fl oz", 29.57), (".5 cup", 118.3), (".25 cup", 59.15), ("2 tbsp", 29.58)]
UNI = {"unidade": ["medium", "1 fruit", "1 pepper", "1 frankfurter", "1 link", "1 fillet", "1 date", "1 fig", "1 prune", "1 tortilla", "1 large", "1 whole", "1 regular", "1 cherry", "1 beet", "1 lobster", "1 crab", "1 avocado", "1 lemon", "1 olive", "1 kernel", "1 peanut", "1 almond"],
       "dente": ["clove"], "folha": ["leaf", "leaves"], "maco": ["bunch"], "ramo": ["sprig"], "fatia": ["slice"], "lata": ["1 can"], "pacote": ["package", "packet", "envelope"]}
def pesos_usda(ndb):
    gml = None; un = {}
    for lab, g in W[ndb].items():
        qtd, txt = lab.split(" ", 1)
        try: qtd = float(qtd)
        except ValueError: continue
        if gml is None:
            for v, ml in VOL:
                vq, vt = v.split(" ", 1)
                if txt == vt or txt.startswith(vt + ",") or txt.startswith(vt + " ("):
                    gml = g / (qtd * ml); break
        for med, chaves in UNI.items():
            if med not in un and any(c in lab for c in chaves) and not any(t in txt for t in ("cup", "tbsp", "tsp", "oz", "lb")):
                un[med] = (round(g / qtd, 2), f"USDA SR28 {ndb} {lab}")
    return gml, un
for chave, rx, alim, ndb, unids in XM.X:
    gml, un = (pesos_usda(ndb) if ndb else (None, {}))
    un.update(unids)
    ING.append({"chave": chave, "regex": rx, "alimento_id": alim, "g_por_ml": gml,
                "fonte_densidade": f"USDA SR28 {ndb} ({FD[ndb]})" if gml else None, "unidades": un})
    for med in ["xicara", "colher_sopa", "colher_sobremesa", "colher_cha", "colher_cafe", "copo_americano"]:
        if gml: linhas.append([chave, alim or "", med, M.MEDIDAS_ML[med], round(gml * M.MEDIDAS_ML[med], 1), f"USDA SR28 {ndb} ({FD[ndb]})"])
    for med, (g, f) in un.items(): linhas.append([chave, alim or "", med, "", g, f])
# unidades automáticas também para os ingredientes da tabela base
for i, (chave, rx, alim, dens, unids) in zip(ING, M.I):
    if isinstance(dens, tuple):
        for med, v in pesos_usda(dens[0])[1].items():
            if med not in i["unidades"]: i["unidades"][med] = v; linhas.append([chave, alim or "", med, "", v[0], v[1]])
for med, (g, f) in XM.ESTIMATIVAS.items(): linhas.append(["(qualquer)", "", med, "", g, f])
with open(f"{outdir}/medidas_caseiras.csv", "w", newline="") as f:
    w = csv.writer(f); w.writerow(["ingrediente", "alimento_id", "medida", "ml_da_medida", "gramas", "fonte"]); w.writerows(linhas)
json.dump({"metadados": {"medidas_ml": M.MEDIDAS_ML,
    "fontes": ["USDA SR28 (domínio público): pesos por xícara/colher, convertidos para g/ml e aplicados ao volume da medida brasileira",
               "IBGE, POF 2008-2009, Tabela de Medidas Referidas (2011), via planilha em https://github.com/brolesi/taco: pesos de lata, fatia, pacote",
               "Itens marcados 'não verificado': peso usual de embalagem"],
    "nota": "Medidas niveladas. Volumes das medidas: convenção de receitas brasileiras (não verificada em norma); copo americano conferido indiretamente pela POF."},
    "ingredientes": ING}, open(f"{outdir}/medidas_caseiras.json", "w"), ensure_ascii=False, indent=1)
json.dump({"metadados": {"fonte": "USDA National Nutrient Database for Standard Reference, Legacy (SR28), domínio público; cópia em https://github.com/maxsu/USDA-SR28"},
           "alimentos": sorted(US.values(), key=lambda x: x["id"])}, open(f"{outdir}/alimentos_usda_complemento.json", "w"), ensure_ascii=False, indent=1)

# ---------- parser das linhas do afrodite ----------
FR = {"½": .5, "¼": .25, "¾": .75, "⅓": 1/3, "⅔": 2/3}
PAL = {"meia": .5, "meio": .5, "um": 1, "uma": 1, "dois": 2, "duas": 2, "tres": 3, "três": 3, "quatro": 4}
NUM = r"(?P<q>(\d+\s*[½¼¾⅓⅔])|(\d+\s+\d+\s*[/⁄]\s*\d+)|(\d+\s*[/⁄]\s*\d+)|(\d+[.,]\d+)|\d+|[½¼¾⅓⅔]|meia|meio|uma?|duas|dois|tr[eê]s|quatro)"
UN = [("xicara", r"x[íi]c(ara)?s?\.?\s*(\(\s*(de )?ch[áa]\s*\)|de ch[áa])?"),
      ("colher_sopa", r"(colher(es)?|col\.?)\s*(\(\s*(de )?sopa\s*\)|de sopa|sopa)"),
      ("colher_sobremesa", r"colher(es)?\s*(\(\s*(de )?sobremesa\s*\)|de sobremesa)"),
      ("colher_cha", r"(colher(es)?|col\.?)\s*(\(\s*(de )?ch[áa]\s*\)|de ch[áa])"),
      ("colher_cafe", r"colher(es)?\s*(\(\s*(de )?caf[ée]\s*\)|de caf[ée])"),
      ("copo_requeijao", r"copos?\s*(\(\s*)?de requeij[ãa]o\s*\)?(?=\s*(de|do|da)\s)"),
      ("colher_sopa_assumida", r"colher(es)?(\s+(cheias?|rasas?|bem cheias?))?(?!\s*\(?\s*(de )?(ch[áa]|caf[ée]|sobremesa))"),
      ("copo_assumido", r"copos?(?!\s*\(?\s*(de )?(caf[ée]|americano|tipo americano))"),
      ("copo_americano", r"copos?\s*(\(\s*(tipo )?americano\s*\)|americanos?|tipo americano)"),
      ("kg", r"(kg|quilos?)\b"), ("g", r"(g|grs?|gramas?)\b"), ("ml", r"ml\b"), ("litro", r"(l|litros?)\b"),
      ("xicara_cafe", r"x[íi]caras?\s*(\(\s*)?(de )?caf[ée]\s*\)?"),
      ("folha", r"folhas?\b"), ("maco", r"ma[çc]os?\b|maço\b"), ("ramo", r"(ramos?|raminhos?|galhos?)\b"), ("cabeca", r"cabe[çc]as?\b"),
      ("garrafa", r"garrafas?\b"), ("fio", r"fios?\b"), ("dose", r"doses?\b"), ("tira", r"tiras?\b"), ("rodela", r"rodelas?\b"), ("unidade", r"(paus?|espigas?|ramas?)\b"), ("punhado", r"punhados?\b"), ("pedaco", r"peda[çc]os?\b"),
      ("barra", r"barras?\b"), ("pote", r"potes?\b"), ("file", r"fil[ée]s?\b"),
      ("lata", r"latas?\b"), ("dente", r"dentes?\b"), ("tablete", r"tabletes?\b"), ("envelope", r"envelopes?\b"),
      ("fatia", r"fatias?\b"), ("vidro", r"vidros?\b"), ("caixa", r"caixas?|caixinhas?\b"), ("pacote", r"pacotes?\b")]
ASSUMIDAS = {"colher_sopa_assumida": 15, "copo_assumido": 240}
assumidas = set(); estimadas = set()
AMBIG = r"(colher(es)?|copos?|x[íi]caras? \(?caf[ée])"
IGN = r"a gosto|pitada|para untar|para polvilhar|para decorar|para enfeitar|opcional|q\.?b\.?"
def qnum(s):
    s = s.strip().replace("⁄", "/")
    if s in PAL: return PAL[s]
    m = re.match(r"(\d+)\s*([½¼¾⅓⅔])$", s)
    if m: return int(m.group(1)) + FR[m.group(2)]
    m = re.match(r"(\d+)\s*e\s*(\d+)\s*/\s*(\d+)$", s)
    if m: return int(m.group(1)) + int(m.group(2)) / int(m.group(3))
    if s in FR: return FR[s]
    m = re.match(r"(\d+)\s+(\d+)\s*/\s*(\d+)$", s)
    if m: return int(m.group(1)) + int(m.group(2)) / int(m.group(3))
    m = re.match(r"(\d+)\s*/\s*(\d+)$", s)
    if m: return int(m.group(1)) / int(m.group(2))
    return float(s.replace(",", "."))
def acha_ing(t):
    best = None
    for k, i in enumerate(ING):
        m = re.search(i["regex"], t)
        if m and (best is None or (m.start(), -(m.end() - m.start())) < best[0]): best = ((m.start(), -(m.end() - m.start())), k, i)
    return best[2] if best else None
TEMPERO = r"\b(sal|pimenta|alho|salsa|salsinha|cebolinha|cheiro[- ]verde|or[ée]gano|louro|cominho|noz[- ]moscada|canela|p[áa]prica|a[çc]afr[ãa]o|c[úu]rcuma|gengibre|curry|manjeric[ãa]o|alecrim|tomilho|coentro|hortel[ãa]|ervas?|raspas?|cravo|lim[ãa]o|vinagre)\b"
def parse(l):
    t = unicodedata.normalize("NFC", l.lower()).replace("\xa0", " ").strip(" -•*·\t;.–")
    mc = re.match(r"^([^:\d]{3,40}):\s*(\d.*)$", t)   # "fermento em pó: 1 colher de sopa (12g)"
    if mc:
        tail = mc.group(2)
        t = tail if acha_ing(tail) else tail + " de " + mc.group(1)
    if not t: return ("vazio", None)
    m = re.match(NUM + r"\s*(e meia\s*)?", t)
    if re.search(IGN, t): return ("ignorado", None)
    if not m:
        if re.match(TEMPERO, t): return ("tempero_sem_quantidade", None)
        if acha_ing(t): return ("sem_quantidade_zero", t[:40])
        return ("titulo", None) if len(t.split()) <= 4 else ("sem_quantidade", None)
    q = qnum(m.group("q")) + (0.5 if m.group(0).rstrip().endswith("e meia") else 0); rest = t[m.end():]
    un = "unidade"
    for nome, rx in UN:
        mm = re.match(rx, rest)
        if mm: un = nome; rest = rest[mm.end():]; break
    else:
        if re.match(AMBIG, rest): return ("medida_ambigua", rest[:30])
    rest = re.sub(r"^\s*(\([^)]*\))?\s*(de |do |da |dos |das )?", "", rest)
    ing = acha_ing(rest)
    # peso declarado entre parênteses na própria linha ("1 xícara (chá) de coco ralado (50g)") tem prioridade
    dec = re.search(r"\((?:[^)]*?\s)?(\d+(?:[.,]\d+)?)\s*(g|gramas?)\b[^)]*\)", rest)
    if un not in ("g", "kg") and dec and ing is not None:
        gd = float(dec.group(1).replace(",", "."))
        if un in M.MEDIDAS_ML and ing.get("g_por_ml"):
            VALID.append((ing["chave"], un, q, gd, q * M.MEDIDAS_ML[un] * ing["g_por_ml"]))
        return ("ok", (ing, gd))
    if un in ("g", "kg") and ing is not None and ing.get("g_por_ml"):
        mm = re.search(r"\(\s*" + NUM + r"\s*(?P<u2>x[íi]caras?|colher(es)?)\s*(\(?\s*(de )?(?P<t>ch[áa]|sopa)\)?)?", rest)
        if mm and (mm.group("u2").startswith("x") or mm.group("t")):
            u2 = "xicara" if mm.group("u2").startswith("x") else ("colher_sopa" if mm.group("t") == "sopa" else "colher_cha")
            try: VALID.append((ing["chave"], u2, qnum(mm.group("q")), q * (1000 if un == "kg" else 1), qnum(mm.group("q")) * M.MEDIDAS_ML[u2] * ing["g_por_ml"]))
            except Exception: pass
    if ing is None and un in ("g", "kg"):
        a = taco_auto(rest)
        if a: ing = {"chave": "auto:" + a["descricao"], "alimento_id": a["id"], "auto": True}
    if un == "g": g = q
    elif un == "kg": g = q * 1000
    elif ing is None: return ("ingrediente_desconhecido", rest[:30])
    elif un in ("ml", "litro") or un in M.MEDIDAS_ML or un in ASSUMIDAS:
        ml = q * (1 if un == "ml" else (M.MEDIDAS_ML.get(un) or ASSUMIDAS[un]))
        if un in ASSUMIDAS: assumidas.add(un)
        if not ing["g_por_ml"]: return ("sem_densidade", ing["chave"])
        g = ml * ing["g_por_ml"]
    elif un in ing["unidades"]: g = q * ing["unidades"][un][0]
    elif un in XM.ESTIMATIVAS:
        v = XM.ESTIMATIVAS[un][0]
        g = q * v * (ing["g_por_ml"] if un in ("fio", "garrafa", "dose", "xicara_cafe") and ing.get("g_por_ml") else 1)
        estimadas.add(un)
    else: return ("unidade_sem_peso", f"{ing['chave']}/{un}")
    if ing is None: return ("ingrediente_desconhecido", rest[:30])
    if un not in ("g", "kg", "ml", "litro") and g > 1500: return ("peso_suspeito", f"{ing['chave']}/{un}")
    return ("ok", (ing, g))

VALID = []
# tipos de refeição por palavra do nome (sem acento); vazio = usuário classifica
TIPOS = [(r"\b(bolo|torta doce|cookie|biscoito|muffin|brownie|brigadeiro|doce|pudim|mousse|sorvete|bombom|trufa|cupcake|pave|quindim|beijinho|cocada|pao)", ["lanche"]),
         (r"\b(panqueca|tapioca|pao|cuscuz|vitamina|smoothie|granola|omelete|crepioca|mingau)", ["cafe"]),
         (r"\b(arroz|feijao|frango|carne|peixe|bacalhau|lombo|file|bife|risoto|macarrao|lasanha|escondidinho|moqueca|strogonoff|estrogonofe|picadinho|costela|torta salgada|empadao|nhoque|sopa|caldo|salada|polenta|feijoada|camarao|pernil|almondega|hamburguer|quibe)", ["almoco", "jantar"])]
# alérgenos por palavra-chave, mesma regra de build_base.py
_src = open(spec_p.replace("medidas_spec.py", "build_base.py")).read()
ALERG = eval(_src[_src.index("ALERG = ") + 8:_src.index("}\n", _src.index("ALERG = ")) + 1])
afro = json.load(open(afro_p)); st = collections.Counter(); faltas = collections.Counter(); calc = []; n3 = 0
for r in afro:
    s = {x["nome"].strip(): [c.strip() for c in x["conteudo"] if c.strip()] for x in r.get("secao", [])}
    raw = s.get("Ingredientes", [])
    lines = [p for l in raw for p in re.split(r"(?<=[a-zà-úA-Z\)])(?=\d)|(?<=[a-zà-ú\)])(?=[A-ZÀ-Ú])|(?<=:)(?=\s*[½¼¾\d])|(?<=\S)\s*-\s+(?=[\d½¼¾])|(?<=\))\s*-\s*(?=[A-ZÀ-Úa-zà-ú\d])", l) if p.strip()]
    if len(lines) < 3: continue
    n3 += 1; itens = []; falhas = []; assumidas.clear(); estimadas.clear(); sem_q = 0; zeros = []
    for l in lines:
        k, v = parse(l); st[k] += 1
        if k == "ok": itens.append((l, v))
        elif k in ("ignorado", "titulo", "vazio"): continue
        elif k == "tempero_sem_quantidade": sem_q += 1
        elif k == "sem_quantidade_zero": zeros.append(l.strip())
        else: falhas.append(l.strip()); faltas[(k, v)] += 1
    def peso_conhecido(l):
        m2 = re.match(r"^[\s\-•*]*(\d+(?:[.,]\d+)?)\s*(kg|g|grs?|gramas?|ml|l|litros?)\b", l.lower())
        if not m2: return None
        v = float(m2.group(1).replace(",", ".")); return v * (1000 if m2.group(2) in ("kg", "l", "litro", "litros") else 1)
    peso_ok = sum(g for _, (_, g) in itens)
    pf = [peso_conhecido(l) for l in falhas]
    if any(v is not None and v > 0.1 * (peso_ok + v) for v in pf) or sum(v is None for v in pf) > 1: falhas.append("__rejeitada__")
    quantificadas = len(itens) + len(falhas)
    cobertura = len(itens) / quantificadas if quantificadas else 0
    if itens and cobertura >= 0.8 and "__rejeitada__" not in falhas:
        tot = collections.defaultdict(float); peso = 0; inc = set()
        for l, (ing, g) in itens:
            peso += g; a = ALIM.get(ing["alimento_id"]) if ing["alimento_id"] else None
            for n in ["energia_kcal", "proteina_g", "carboidrato_g", "gordura_g", "fibra_g", "sodio_mg"]:
                v = (a or {}).get(n) if a else 0.0
                if v is None: inc.add(f"{ing['chave']}:{n}"); continue
                tot[n] += v * g / 100
        txt = sem_acento(r["nome"])
        tipos = sorted({t for rx, ts in TIPOS for t in ts if re.search(rx, txt)})
        tipos_por_ing = False
        if not tipos:  # fallback pelos ingredientes
            peso_t = sum(g for _, (_, g) in itens) or 1
            doce = sum(g for _, (i2, g) in itens if re.search(r"acucar|leite condensado|chocolate|doce de leite|mel$|gelatina com|cacau|creme de avela|marshmallow|goiabada|geleia", i2["chave"]))
            salg = any(re.search(r"carne|frango|file mignon|costela|camarao|bacalhau|salmao|tilapia|atum|sardinha|lula|polvo|linguica|salsicha|bacon|presunto|peito de peru|macarrao|arroz|feijao|batata|mandioca|lagosta|mexilhao|caranguejo", i2["chave"]) for _, (i2, g) in itens)
            if doce / peso_t >= 0.1 and not salg: tipos = ["lanche"]; tipos_por_ing = True
            elif salg: tipos = ["almoco", "jantar"]; tipos_por_ing = True
        alg = set()
        for l, (ing, g) in itens:
            a2 = ALIM.get(ing["alimento_id"]) if ing["alimento_id"] else None
            alg |= set((a2 or {}).get("alergenos", []))
            alg |= {k for k, rx in ALERG.items() if re.search(rx, l.lower())}
        rend = " ".join(c for c in s.get("Outras informações", []) if "endimento" in c)[:80]
        calc.append({"id": "afrodite:" + r["_id"]["$oid"], "nome": r["nome"].strip(), "rendimento_texto": rend or None,
            "ingredientes": [{"linha": l, "ingrediente": ing["chave"], "correspondencia_automatica": ing.get("auto", False), "alimento_id": ing["alimento_id"], "gramas": round(g, 1)} for l, (ing, g) in itens],
            "peso_ingredientes_g": round(peso, 1), "total": {k: round(v, 2) for k, v in tot.items()},
            "tipos_refeicao": tipos, "tipos_pelos_ingredientes": tipos_por_ing, "alergenos": sorted(alg), "sem_dado": sorted(inc), "medidas_assumidas": sorted(assumidas), "unidades_estimadas": sorted(estimadas), "temperos_sem_quantidade": sem_q,
            "itens_sem_quantidade_contados_zero": zeros, "linhas_nao_calculadas": falhas, "completa": not falhas, "cobertura_linhas": round(cobertura, 2), "estimado": True})
_vistos = set(); _u = []
for x in calc:
    k = (x["nome"].lower(), tuple(i["linha"] for i in x["ingredientes"]))
    if k not in _vistos: _vistos.add(k); _u.append(x)
calc = _u
json.dump({"metadados": {"descricao": "Receitas do afrodite.json com todas as linhas de ingrediente convertidas para gramas pela tabela de medidas caseiras; macros pela TACO (ou USDA SR28 quando a TACO não tem o item). Valores estimados: medidas caseiras variam, e linhas 'a gosto' contam 0.",
    "total": len(calc)}, "receitas": calc}, open(f"{outdir}/receitas_afrodite_calculadas.json", "w"), ensure_ascii=False, indent=1)
print("receitas com 3+ linhas:", n3, "| calculadas:", len(calc), "| completas:", sum(x["completa"] for x in calc))
print("linhas:", dict(st))
print("principais faltas:", faltas.most_common(40))

# conferência da tabela contra pesos declarados nas próprias receitas
import statistics
vs = collections.defaultdict(list)
for k, u, q, gd, gt in VALID:
    if q > 0 and gt > 0: vs[(k, u)].append(gd / gt)
rows = [(k, u, len(v), round(statistics.median(v), 2), round(min(v), 2), round(max(v), 2)) for (k, u), v in vs.items() if len(v) >= 3]
rows.sort(key=lambda r: -r[2])
with open(f"{outdir}/medidas_conferencia.csv", "w", newline="") as f:
    w = csv.writer(f); w.writerow(["ingrediente", "medida", "pares", "mediana_declarado_sobre_tabela", "min", "max"]); w.writerows(rows)
print("pares conferidos:", sum(r[2] for r in rows), "ingrediente/medida:", len(rows))
for r in rows: print(r)
