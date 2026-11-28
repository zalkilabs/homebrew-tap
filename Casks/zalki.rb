cask "zalki" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0-rc.9"
  sha256 arm:   "11596a26d85a61bce52ba4d40892c6d8216049d4cbcfa6845f040d3c50c5c070",
         intel: "99011670b6ef68bd20e848fa2159ad360acc0d1ba5c61783cf5e118f66ddf3f0"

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
