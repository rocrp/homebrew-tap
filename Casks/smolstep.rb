cask "smolstep" do
  version "0.3.0"
  sha256 "7726ddb4095f966a2b3c17aeda313f109f05b2f2c2849ef870050ed583c46bdd"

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
