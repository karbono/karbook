# Karbook

Lector y reproductor de audiolibros para **BookOrbit** (y Audiobookshelf), en Android.

Karbook es una versión modificada de [Absorb](https://github.com/pounat/absorb), de BarnabasApps. Gracias a su autor por el trabajo original.

## Instalar

1. Descarga el APK `universal` de la [última versión](https://github.com/karbono/karbook/releases/latest).
2. Ábrelo en el móvil y permite instalar apps de ese origen.

## Actualizaciones

La app consulta las releases de este repositorio. Cuando hay una versión nueva, envía una notificación y ofrece instalarla desde la propia app (comprueba el SHA-256 antes de instalar).

## Compilar

```
flutter build apk --release --flavor dev --target-platform android-arm,android-arm64 --dart-define=GITHUB_BUILD=true
```

Necesitas tu propia clave en `android/key.properties`.

## Licencia

GPL-3.0, igual que el proyecto original. Ver `LICENSE`.
