cask "denko" do
  version "1.3.0"
  sha256 "1501a41bd8c95127ef95aec02dba8e5ad78fffccff2882413d18d47d05b333ed"

  url "https://github.com/oriharu-heaven/Denko/releases/download/v#{version}/Denko-#{version}.dmg"
  name "Denko"
  desc "Menu bar that turns into a station LED board"
  homepage "https://github.com/oriharu-heaven/Denko"

  # アプリ自身が Sparkle で更新するので、brew upgrade では入れ替えない
  auto_updates true
  depends_on macos: :sonoma

  app "Denko.app"

  uninstall quit: "com.haru.Denko"

  zap trash: [
    "~/Library/Application Support/Denko",
    "~/Library/Caches/com.haru.Denko",
    "~/Library/HTTPStorages/com.haru.Denko",
    "~/Library/Preferences/com.haru.Denko.plist",
  ]
end
