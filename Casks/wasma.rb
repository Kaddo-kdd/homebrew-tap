# Homebrew Cask for Wasma v0.5.3 (macOS Apple Silicon ARM64).
# Target tap repository: Kaddo-kdd/homebrew-tap
# Install command once tap is created: brew install --cask kaddo-kdd/tap/wasma
# Consumes the official prebuilt .pkg installer from GitHub Releases.

cask "wasma" do
  arch arm: "arm64"

  version "0.5.3"
  sha256 "550bd7fd92cee9c1c0a6837dbbc33b1c6355322badfbcedf44033019a5e03f96"

  url "https://github.com/Kaddo-kdd/wasma/releases/download/v#{version}/Wasma-v#{version}-#{arch}.pkg"
  name "Wasma"
  desc "Verifiable WebAssembly component toolchain and independent runtime CLI"
  homepage "https://wasma.org"

  depends_on arch: :arm64

  pkg "Wasma-v#{version}-#{arch}.pkg"

  uninstall pkgutil: "org.wasma.cli",
            delete:  "/usr/local/bin/wasma"
end
