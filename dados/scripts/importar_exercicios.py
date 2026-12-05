"""Converte o exercises.json do free-exercise-db para o catálogo do app (doc 09).

Uso:
    curl -sSL -o /tmp/exercises.json \
      https://raw.githubusercontent.com/yuhonas/free-exercise-db/main/dist/exercises.json
    python3 dados/scripts/importar_exercicios.py /tmp/exercises.json dados/exercicios.json

Mantém o nome original (inglês) e traduz só as listas fechadas do esquema
(músculos, equipamento, categoria, força, nível, mecânica). O nome em português
fica em dados/exercicios_pt.json, escrito à mão (doc 09, decisão "Nome em português").
A versão do catálogo é o SHA-256 do arquivo de origem: mudou a origem, muda a versão.
"""
import datetime
import hashlib
import json
import sys

MUSCULOS = {
    "abdominals": "abdômen", "abductors": "abdutores", "adductors": "adutores",
    "biceps": "bíceps", "calves": "panturrilhas", "chest": "peitoral",
    "forearms": "antebraços", "glutes": "glúteos", "hamstrings": "posteriores da coxa",
    "lats": "dorsais", "lower back": "lombar", "middle back": "meio das costas",
    "neck": "pescoço", "quadriceps": "quadríceps", "shoulders": "ombros",
    "traps": "trapézio", "triceps": "tríceps",
}
EQUIPAMENTOS = {
    "barbell": "barra", "dumbbell": "halter", "other": "outro", "body only": "peso corporal",
    "cable": "cabo", "machine": "máquina", "kettlebells": "kettlebell", "bands": "elástico",
    "medicine ball": "medicine ball", "exercise ball": "bola suíça", "foam roll": "rolo de espuma",
    "e-z curl bar": "barra W", None: None,
}
# tipo do esquema 04: 'forca' | 'cardio' | 'mobilidade'
TIPOS = {
    "strength": "forca", "powerlifting": "forca", "olympic weightlifting": "forca",
    "strongman": "forca", "plyometrics": "forca", "cardio": "cardio", "stretching": "mobilidade",
}
CATEGORIAS = {
    "strength": "musculação", "powerlifting": "powerlifting",
    "olympic weightlifting": "levantamento olímpico", "strongman": "strongman",
    "plyometrics": "pliometria", "cardio": "cardio", "stretching": "alongamento",
}
FORCAS = {"pull": "puxar", "push": "empurrar", "static": "estático", None: None}
NIVEIS = {"beginner": "iniciante", "intermediate": "intermediário", "expert": "avançado"}
MECANICAS = {"compound": "multiarticular", "isolation": "isolado", None: None}


def converter(origem: list) -> list:
    saida = []
    for e in origem:
        # KeyError aqui = valor novo no catálogo de origem: atualizar as tabelas acima.
        saida.append({
            "origem_id": e["id"],
            "nome_original": e["name"],
            "tipo": TIPOS[e["category"]],
            "categoria": CATEGORIAS[e["category"]],
            "equipamento": EQUIPAMENTOS[e.get("equipment")],
            "forca": FORCAS[e.get("force")],
            "nivel": NIVEIS[e["level"]],
            "mecanica": MECANICAS[e.get("mechanic")],
            "musculos_primarios": [MUSCULOS[m] for m in e["primaryMuscles"]],
            "musculos_secundarios": [MUSCULOS[m] for m in e["secondaryMuscles"]],
            "instrucoes": e["instructions"],  # em inglês
            "imagens": e["images"],  # caminhos relativos a exercises/ no repositório de origem
        })
    ids = [x["origem_id"] for x in saida]
    assert len(ids) == len(set(ids)), "origem_id repetido"
    return sorted(saida, key=lambda x: x["origem_id"])


def main(entrada: str, saida: str) -> None:
    bruto = open(entrada, "rb").read()
    exercicios = converter(json.loads(bruto))
    doc = {
        "fonte": "free-exercise-db (Unlicense), https://github.com/yuhonas/free-exercise-db, dist/exercises.json",
        "versao_catalogo": "fed-" + hashlib.sha256(bruto).hexdigest()[:12],
        "baixado_em": datetime.date.today().isoformat(),
        "total": len(exercicios),
        "exercicios": exercicios,
    }
    with open(saida, "w", encoding="utf-8") as f:
        json.dump(doc, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(f"{len(exercicios)} exercícios, versão {doc['versao_catalogo']}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
