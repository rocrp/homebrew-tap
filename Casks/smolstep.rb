cask "smolstep" do
  version "0.2.0"
  sha256 "9cbe61b95fcf484e81fff14b7e85b52c335e5a3c5caf80ee19565b9d6e09d64f"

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
