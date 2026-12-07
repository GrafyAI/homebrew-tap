cask "grafy" do
  version "0.6.0"
  sha256 "647eb3dc0cb3affb388ccd52a4bccda03d218c8ba2420b6f59b7bf3aa71f872e"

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
