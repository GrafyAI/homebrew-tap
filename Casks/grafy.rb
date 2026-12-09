cask "grafy" do
  version "0.6.2"
  sha256 "cc348ba72c544358c64c6c681229cf3228342833ad463afcd63e0303f22cf41f"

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
