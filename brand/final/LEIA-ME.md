# Ícone do Escalada: busto grego com louros

A imagem de origem foi gerada pelo usuário num gerador de imagem em 02/12/2026 (`original-estatua.jpg`, 512 × 512, JPEG).

## Arquivos

| Arquivo | Uso |
|---|---|
| `android/app/src/main/res/` | Já copiado para `android/app/src/main/res/` do app. Tem o ícone adaptativo (API 26+) e os ícones legados `ic_launcher` e `ic_launcher_round` em mdpi a xxxhdpi. |
| `play-store-512.png` | Ícone da Play Store, se o app for publicado um dia. |
| `icone-1024-referencia.png` | Versão maior para documentação e apresentação. É ampliação, então não use para impressão. |
| `previa-mascaras-e-tamanhos.png` | Teste nas máscaras círculo, squircle, quadrado e gota, e em 192, 96, 64, 48, 32 e 24 px sobre fundo claro e escuro. |

## Nome do app no Android

O nome é **Escalada**. No projeto Flutter, ajuste o rótulo em `android/app/src/main/AndroidManifest.xml`:

```xml
<application android:label="Escalada" ...>
```

## Logotipo

A pasta `logotipo/` tem as assinaturas horizontal e vertical e o nome sozinho, cada um em PNG transparente para fundo escuro e para fundo claro. O nome usa Cinzel 600 com espaçamento de 0,08 em. As regras de uso estão no manual da marca, em [`../manual/manual-da-marca.html`](../manual/manual-da-marca.html).

## Como o ícone adaptativo foi montado

- A camada de frente (`ic_launcher_foreground`) é a imagem inteira, em 108 dp. O busto e os louros ficam dentro do círculo de 66 dp da zona segura, então nenhuma máscara corta o rosto (ver prévia).
- A camada de fundo é a cor `#1E2227`. Ela só aparece nas bordas durante a animação de parallax.
- Os ícones legados usam um recorte mais fechado (pixels 60 a 452 da original), para o busto ocupar mais área em 48 dp.

## Paleta tirada da imagem

| Papel | HEX | Como foi obtida |
|---|---|---|
| Fundo grafite | `#1E2227` | Média do fundo da imagem |
| Fundo escuro | `#13161B` | Canto inferior direito |
| Mármore | `#D8D7D2` | Média dos pixels claros e neutros |
| Dourado (louros) | `#B4A482` | Média dos pixels dourados |

## Alternativa com flutter_launcher_icons

Se preferir gerar pelo pacote, em vez de copiar a pasta `res`:

```yaml
flutter_launcher_icons:
  android: true
  ios: false
  image_path: "assets/icon/icone-1024-referencia.png"
  adaptive_icon_background: "#1E2227"
  adaptive_icon_foreground: "assets/icon/ic_launcher_foreground_432.png"
```

Para isso, copie `android/app/src/main/res/mipmap-xxxhdpi/ic_launcher_foreground.png` para `assets/icon/ic_launcher_foreground_432.png`.

## Limites conhecidos

- O ícone é imagem em pixels. Não existe versão vetorial e a origem tem só 512 px, então os tamanhos acima de 512 são ampliações.
- Falta o ícone temático do Android 13+ (camada monocromática). Ele precisa de uma silhueta de uma cor só do busto, que ainda não foi feita. Sem ela, o Android mostra o ícone colorido normal.
- Em 24 px o perfil ainda é reconhecível, mas os louros viram uma mancha dourada. Sobre papel de parede escuro, a borda do ícone se mistura com o fundo.
- Direitos de uso: dependem dos termos do gerador que criou a imagem. Para uso pessoal não há problema prático. Para publicar, confira esses termos.
