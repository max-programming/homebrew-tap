cask "coolrest" do
  version "1.0.1"
  sha256 "ad3b73053d9cdf2fe5d0b55658c25d354df495da2faf1ddf84bd3a1ce3d9537d"

  url "https://github.com/max-programming/CoolRest/releases/download/v#{version}/CoolRest-#{version}-arm64.zip"
  name "CoolRest"
  desc "Menu bar monitor for MacBook palm-rest battery temperature, power flow, and load"
  homepage "https://github.com/max-programming/CoolRest"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CoolRest.app"

  zap trash: [
    "~/Library/Preferences/me.usmans.coolrest.plist",
  ]

  caveats <<~EOS
    CoolRest is ad-hoc signed rather than Apple Developer notarized.
    Remove the macOS quarantine attribute once before opening:
      xattr -cr /Applications/CoolRest.app
  EOS
end
