cask "grafy" do
  version "0.5.0"
  sha256 "0a8fa064ad6f81260bd70b16f430775691d43fab1c39ffa82b6d520f2276fc96"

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
