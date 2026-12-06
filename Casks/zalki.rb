cask "zalki" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-rc.11"
  sha256 arm:   "66d232d1ae4977aabfdc49d637864981b40c68c8bedb3b5eadc462b0812d8bf5",
         intel: "3229564ef52853e803cac663f43da9d0a1a781ea448299d85a845822df610a9d"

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
