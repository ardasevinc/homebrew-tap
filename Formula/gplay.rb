class Gplay < Formula
  desc "Command-line tools for Google Play Console"
  homepage "https://github.com/ardasevinc/google-play-cli"
  version "2.6.2-arda.1"
  license "MIT"

  on_arm do
    url "https://github.com/ardasevinc/google-play-cli/releases/download/v#{version}/gplay_#{version}_darwin_arm64.tar.gz"
    sha256 "fa6a4dcc3df21e2e59989a0ecdf65f4482a9f5406eff21411498ec30b5f27e6a"
  end

  on_intel do
    url "https://github.com/ardasevinc/google-play-cli/releases/download/v#{version}/gplay_#{version}_darwin_amd64.tar.gz"
    sha256 "29e5fb7c3c5f295e48e701f4ef388f3a738ead7a0cbd48b89fd4498c2c88500f"
  end

  depends_on :macos

  def install
    bin.install "gplay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gplay version")
  end
end
