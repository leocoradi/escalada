"""Autoverificação do importador. Rode: python3 dados/scripts/test_importar_exercicios.py"""
from importar_exercicios import converter

exemplo = [
    {"id": "b", "name": "Barbell Squat", "category": "strength", "equipment": "barbell",
     "force": "push", "level": "beginner", "mechanic": "compound",
     "primaryMuscles": ["quadriceps"], "secondaryMuscles": ["glutes", "lower back"],
     "instructions": ["Stand."], "images": ["b/0.jpg"]},
    {"id": "a", "name": "Hamstring Stretch", "category": "stretching", "equipment": None,
     "force": None, "level": "expert", "mechanic": None,
     "primaryMuscles": ["hamstrings"], "secondaryMuscles": [], "instructions": [], "images": []},
]
r = converter(exemplo)
assert [x["origem_id"] for x in r] == ["a", "b"]  # ordenado, para diff estável
assert r[1]["tipo"] == "forca" and r[1]["equipamento"] == "barra"
assert r[1]["musculos_secundarios"] == ["glúteos", "lombar"]
assert r[0]["tipo"] == "mobilidade" and r[0]["equipamento"] is None
try:
    converter([dict(exemplo[0], category="yoga")])
    raise SystemExit("categoria desconhecida deveria falhar")
except KeyError:
    pass
try:
    converter([exemplo[0], exemplo[0]])
    raise SystemExit("id repetido deveria falhar")
except AssertionError:
    pass
print("ok")
