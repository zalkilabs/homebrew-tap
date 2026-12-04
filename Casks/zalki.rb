cask "zalki" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-rc.10"
  sha256 arm:   "bc47979721d5bcb36153dadf738f7a63d12cb0de9130931cd8ebfb2c6b9b03ff",
         intel: "a048a23f3bc4a5b6e665fed174300fbe9eaef6eb5988cfac77e05dd02798cb99"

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
