cask "neonv" do
  version "1.1.3"
  sha256 "f509481001fa65fafc7d94ac475661aca205554f798b84228a62e62deaf97710"

  url "https://github.com/msnodderly/neonv/releases/download/v#{version}/NeoNV-#{version}-macos-universal.dmg"
  name "NeoNV"
  desc "Fast, frictionless text capture"
  homepage "https://github.com/msnodderly/neonv"

  depends_on macos: :sonoma

  app "NeoNV.app"

  zap trash: [
    "~/Library/Preferences/com.msnodderly.NeoNV.plist",
    "~/Library/Saved Application State/com.msnodderly.NeoNV.savedState",
  ]
end
