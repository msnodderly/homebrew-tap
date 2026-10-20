cask "neonv" do
  version "1.1.4"
  sha256 "c22134355bfdfc01f49431508a052374ff185446b12aa6cca356fd752eb287e0"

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
