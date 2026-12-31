cask "tailviewer" do
  version "0.9.5"
  sha256 "4d44bc1afa92953d43286ee847fe7f67b1fa5f793cda689ac047e631ecd8950b"

  url "https://github.com/kaiba42/homebrew-tap/releases/download/tailviewer-v#{version}/TailViewer-#{version}.dmg"
  name "TailViewer"
  desc "Remote desktop viewer for TailRemote hosts"
  homepage "https://github.com/kaiba42/homebrew-tap"

  livecheck do
    url :url
    regex(/^tailviewer-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "TailViewer.app"

  uninstall quit: "local.kaiba.TailViewer"

  zap trash: [
    "~/Library/Application Support/TailViewer",
    "~/Library/Caches/local.kaiba.TailViewer",
    "~/Library/Preferences/local.kaiba.TailViewer.plist",
    "~/Library/Saved Application State/local.kaiba.TailViewer.savedState",
  ]
end
