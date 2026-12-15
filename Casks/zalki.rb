cask "zalki" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "57ebbf41aa54bbf9ceeabd719238f0e204ad63ced8099a076b974d825434db1e",
         intel: "27cd23fc6e0ef10b893f08386e349c9bad0c72116f2b35c8e6e83e35a8e440eb"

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
