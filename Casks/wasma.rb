# Homebrew Cask for Wasma v0.6.1 (macOS Apple Silicon ARM64).
# Target tap repository: Kaddo-kdd/homebrew-tap
# Install command once tap is created: brew install --cask kaddo-kdd/tap/wasma
# Consumes the official prebuilt .pkg installer from GitHub Releases.

cask "wasma" do
  arch arm: "arm64"

  version "0.6.1"
  sha256 "aafa0a0f8ed66255ebc146c353fc2209bdbc8518e9b1a5cb69122032b298b2d6"

  url "https://github.com/Kaddo-kdd/wasma/releases/download/v#{version}/Wasma-v#{version}-#{arch}.pkg"
  name "Wasma"
  desc "Verifiable WebAssembly component toolchain and independent runtime CLI"
  homepage "https://wasma.org"

  depends_on arch: :arm64

  pkg "Wasma-v#{version}-#{arch}.pkg"

  uninstall pkgutil: "org.wasma.cli",
            delete:  "/usr/local/bin/wasma"
end
