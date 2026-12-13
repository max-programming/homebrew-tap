cask "coolrest" do
  version "1.0.0"
  sha256 "d34c4be698adc9e35984c43f3796cc1e864ba0178d3ee13a0d916ab42020b7f5"

  url "https://github.com/max-programming/CoolRest/releases/download/v#{version}/CoolRest-#{version}-arm64.zip"
  name "CoolRest"
  desc "Menu bar monitor for MacBook palm-rest battery temperature, power flow, and load"
  homepage "https://github.com/max-programming/CoolRest"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "CoolRest.app"

  zap trash: [
    "~/Library/Preferences/me.usmans.coolrest.plist",
  ]

  caveats <<~EOS
    CoolRest is ad-hoc signed rather than Apple Developer notarized.
    Install with --no-quarantine to avoid Gatekeeper's first-run prompt:
      brew install --cask --no-quarantine max-programming/tap/coolrest

    Or remove quarantine manually after installing:
      xattr -cr /Applications/CoolRest.app
  EOS
end
