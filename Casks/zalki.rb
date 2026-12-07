cask "zalki" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-rc.12"
  sha256 arm:   "f58b5b192bc1b0e565de98086cb0deae8a92aa2bce8b8a47ad0632c11ff4bfe6",
         intel: "52c40c4b2de3bb987aa9c8470dbd3f50e2db5059320b96ff41f1dbe55de09813"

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
