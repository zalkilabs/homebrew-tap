cask "zalki" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-rc.15"
  sha256 arm:   "1c209a59a183497a317587e4ea9b73358183a23d9d32bc7bd9d1d734fbce8589",
         intel: "a54011293baf5441db1794b8f7665db2c7a44b8e808f57a9cf8f7d0a892d1bda"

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
