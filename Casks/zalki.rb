cask "zalki" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-rc.13"
  sha256 arm:   "97fa642f13e1ff01d4b052eac66589a260dcba98a85c7634ab81654dd3c8f427",
         intel: "9007a8a1f56f2e7ba9e0f44396f6ab3af85e441ce1c6c882e184f8eaa0664e93"

  url "https://github.com/zalkilabs/zalki/releases/download/v#{version}/zalki_#{version}_darwin_#{arch}.tar.gz"
  name "Zalki"
  desc "Local messaging between AI coding sessions"
  homepage "https://github.com/zalkilabs/zalki"

  depends_on macos: :monterey

  binary "zalki"
  bash_completion "completions/zalki.bash"
  zsh_completion "completions/_zalki"
  fish_completion "completions/zalki.fish"

  caveats <<~EOS
    Configure integrations explicitly with zalki install.
    Upgrade the binary and refresh integrations together with zalki upgrade.
    Run zalki uninstall before brew uninstall zalki.
    Keep the same native config-directory environment when installing or upgrading integrations.
  EOS
end
