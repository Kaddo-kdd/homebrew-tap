# Homebrew Tap (`INI-013`)

> **Estado:** Cask `Casks/wasma.rb` actualizado con el instalador real de **`Wasma v0.3.0`** (`Wasma-v0.3.0-arm64.pkg`) y su SHA-256 verificado desde `INSTALLER_SHA256SUMS`. Pendiente únicamente crear el repositorio público `Kaddo-kdd/homebrew-tap` (requiere autorización humana).

- **Comando previsto:** `brew install --cask kaddo-kdd/tap/wasma`
- **Artefacto consumido:** `https://github.com/Kaddo-kdd/wasma/releases/download/v0.3.0/Wasma-v0.3.0-arm64.pkg`
- **SHA-256 real (`v0.3.0`):** `730974887a05bc287e1c50316dc1e15b19b9d2c46904bd2bdb3ab93aeeb70b5a`
- **Limitación documentada:** el `.pkg` actual no cuenta con firma Apple Developer ID ni notarización; los usuarios de macOS pueden requerir autorización explícita en Gatekeeper o descarga directa desde GitHub Releases.

## Pasos para publicar el tap

1. Crear el repositorio público `Kaddo-kdd/homebrew-tap`.
2. Copiar `packaging/homebrew/Casks/wasma.rb` a `Casks/wasma.rb` en `Kaddo-kdd/homebrew-tap`.
3. Validar en macOS ARM64 con:
   ```bash
   brew audit --cask --strict Casks/wasma.rb
   brew install --cask kaddo-kdd/tap/wasma
   wasma --version
   ```

> `Formula/wasma.rb` se conserva como referencia histórica para el caso en que en una futura release se publiquen tarballs portables `.tar.gz` además del `.pkg` nativo.
