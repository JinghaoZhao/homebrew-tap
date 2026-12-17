cask "podlocal" do
  version "0.6.1"
  sha256 "6369d39a7db60cdd00c39015c8163ccd774bd3a3a2b357ff2bb8e2fa014389c3"

  url "https://github.com/JinghaoZhao/podlocal/releases/download/v#{version}/PodLocal-macOS-Universal.dmg"
  name "PodLocal"
  desc "Open-source local-first AI podcast player, transcriber & knowledge studio"
  homepage "https://podlocal.madvincent.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "PodLocal.app"

  zap trash: [
    "~/Library/Application Support/PodLocal",
    "~/Library/Caches/com.madvincent.podlocal",
    "~/Library/Preferences/com.madvincent.podlocal.plist",
  ]
end
