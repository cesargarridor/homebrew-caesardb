cask "caesardb" do
  version "1.0.0"
  sha256 "b455223326c22d1a9214d0570553906c8abc58641e6f9d1fa71c71d219e100d7"

  url "https://github.com/cesargarridor/caesardb/releases/download/v#{version}/CaesarDB_#{version}_universal.dmg"
  name "CaesarDB"
  desc "Native DynamoDB desktop client"
  homepage "https://cesargarridor.github.io/caesardb/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "CaesarDB.app"

  uninstall quit: "com.cesargarrido.caesardb"

  # `brew uninstall --zap` también borra las conexiones guardadas y las credenciales cifradas de CaesarDB.
  zap trash: [
    "~/Library/Application Support/CaesarDB",
    "~/Library/Application Support/com.cesargarrido.caesardb",
    "~/Library/Caches/com.cesargarrido.caesardb",
    "~/Library/Preferences/com.cesargarrido.caesardb.plist",
    "~/Library/Saved Application State/com.cesargarrido.caesardb.savedState",
    "~/Library/WebKit/com.cesargarrido.caesardb",
  ]
end
