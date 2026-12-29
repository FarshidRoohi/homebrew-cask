cask "kalut" do
  version "1.0.10"
  sha256 "ce3b7aa3acf43e1e66af27eccd5f86661e84f3d1d1af36034ea76e5c71bcc9a2"

  url "https://github.com/Kalut-AI/homebrew-apps/releases/download/v#{version}-linux-x64/Kalut-#{version}-linux-x64.AppImage"
  name "Kalut"
  desc "Desktop client for code reviews and team messages"
  homepage "https://kalut.tech/apps"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-linux-x64$/i)
  end

  depends_on arch: :x86_64
  depends_on :linux

  app_image "Kalut-#{version}-linux-x64.AppImage", target: "Kalut.AppImage"

  zap trash: "~/.local/share/kalut"
end
