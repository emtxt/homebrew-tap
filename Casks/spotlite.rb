cask "spotlite" do
  version "1.0"
  sha256 "a1ea1dd36778c2c757295055ecfb144f577f9d657da4fbde4e733e86f5e558b0"

  url "https://github.com/emtxt/SpotLite/releases/download/v#{version}/SpotLite-#{version}-arm64.zip"
  name "SpotLite"
  desc "Keyboard launcher with calculator, conversions, and Dictionary lookups"
  homepage "https://github.com/emtxt/SpotLite"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "SpotLite.app"

  uninstall quit: "com.defpi.spotlite"

  caveats <<~EOS
    SpotLite is ad hoc signed and unnotarized. If macOS blocks first launch,
    open System Settings > Privacy & Security and choose Open Anyway if you
    trust this release.
  EOS
end
