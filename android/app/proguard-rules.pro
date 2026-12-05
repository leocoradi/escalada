# O plugin google_mlkit_text_recognition referencia os reconhecedores de
# chinês, devanágari, japonês e coreano, que o app não inclui (só latino).
# Sem esta regra o R8 recusa o build por classe ausente.
-dontwarn com.google.mlkit.vision.text.**
