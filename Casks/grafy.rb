cask "grafy" do
  version "0.9.0"
  sha256 "8dffcc0e06c69d25fe50a2b2ea25fded92eef986dc3f70d79bcf2f9f8368099c"

  url "https://github.com/GrafyAI/grafy-desktop/releases/download/v#{version}/Grafy-x86_64.AppImage",
      verified: "github.com/GrafyAI/grafy-desktop/"
  name "Grafy"
  desc "Chat, Creator and coding agents with a real terminal"
  homepage "https://grafy.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Grafy updates itself: it downloads a new version and offers
  # "Restart to update", overwriting the AppImage in place.
  auto_updates true
  depends_on arch: :x86_64
  depends_on :linux

  app_image "Grafy-x86_64.AppImage", target: "Grafy.AppImage"

  zap trash: "~/.config/Grafy"
end
