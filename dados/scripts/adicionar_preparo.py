"""Copia o modo de preparo do afrodite.json para receitas_afrodite_calculadas.json.

Uso: python3 adicionar_preparo.py afrodite.json receitas_afrodite_calculadas.json
O texto é da internet e não foi revisado; o app mostra esse aviso (doc 08).
"""
import json
import re
import sys


def preparo(receita):
    linhas = []
    for s in receita.get("secao", []):
        if "preparo" in s["nome"].lower():
            for l in s["conteudo"]:
                l = re.sub(r"^\s*\d+\s*[-–.)]\s*", "", l).strip()
                if l:
                    linhas.append(l)
    return linhas


def main(origem, destino):
    por_id = {"afrodite:" + r["_id"]["$oid"]: r for r in json.load(open(origem))}
    d = json.load(open(destino))
    for r in d["receitas"]:
        r["modo_preparo"] = preparo(por_id[r["id"]]) if r["id"] in por_id else []
    json.dump(d, open(destino, "w"), ensure_ascii=False, indent=1)
    com = sum(1 for r in d["receitas"] if r["modo_preparo"])
    print(f"{com} de {len(d['receitas'])} receitas com modo de preparo")


if __name__ == "__main__":
    assert preparo({"secao": [{"nome": " Modo de Preparo", "conteudo": ["1 - Bata.", " ", "2) Asse."]}]}) == ["Bata.", "Asse."]
    main(*sys.argv[1:3])
