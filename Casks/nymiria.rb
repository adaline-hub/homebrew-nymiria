cask "nymiria" do
  version "1.0.6"
  sha256 "8807512f8d9145de3702b94cf433d199d9939196c2d597e638ddffcdc16bfce6"

  url "https://github.com/adaline-hub/nymiria-updates/releases/download/v#{version}/Nymiria_#{version}_aarch64.dmg"
  name "Nymiria"
  desc "AI workflow orchestrator — seamless context handoff between Claude, Cursor, Gemini, and more"
  homepage "https://github.com/adaline-hub/nymiria-updates"

  depends_on macos: ">= :monterey"
  arch_is_supported :arm64

  app "Nymiria.app"

  zap trash: [
    "~/Library/Application Support/com.nymiria.app",
    "~/Library/Caches/com.nymiria.app",
    "~/Library/Preferences/com.nymiria.app.plist",
    "~/.nymiria",
  ]
end
