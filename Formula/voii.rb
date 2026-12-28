class Voii < Formula
  desc "Send push notifications via APNs from the terminal"
  homepage "https://github.com/rocrp/homebrew-tap"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/rocrp/homebrew-tap/releases/download/cli-v0.3.0/voii-cli-v0.3.0-darwin-arm64.tar.gz"
      sha256 "fe3cf2c0ff4105012663bf9be902376b1967e8921188b3829fbc13094e086dc1"
    end

    on_intel do
      url "https://github.com/rocrp/homebrew-tap/releases/download/cli-v0.3.0/voii-cli-v0.3.0-darwin-amd64.tar.gz"
      sha256 "99e6c44bfc3d0a393587770a7f79940e8ea173d5f578854f3dface04fe0922e1"
    end
  end

  def install
    bin.install "voii"
  end

  test do
    assert_match "voii", shell_output("#{bin}/voii --help")
  end
end
