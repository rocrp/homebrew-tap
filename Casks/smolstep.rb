cask "smolstep" do
  version "0.1.0"
  sha256 "237ea94ce70fc1814d7ce1291c137a7de9fb47b65793722312f3ffcbc1ab5703"

  url "https://github.com/rocrp/smolstep/releases/download/v#{version}/SmolStep-#{version}.dmg"
  name "SmolStep"
  desc "STEP viewer with an explode slider and Quick Look previews"
  homepage "https://github.com/rocrp/smolstep"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "SmolStep.app"

  zap trash: [
    "~/Library/Containers/dev.rocry.smolstep*",
    "~/Library/Group Containers/C9FPMJGKC4.dev.rocry.smolstep",
  ]

  caveats <<~EOS
    Open SmolStep once so Finder uses it to preview STEP files with Quick Look.
  EOS
end
