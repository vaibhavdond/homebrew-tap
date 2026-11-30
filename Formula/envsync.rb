class Envsync < Formula
  desc "Detect and repair development environment drift"
  homepage "https://github.com/vaibhavdond/envsync"
  version "0.1.1"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vaibhavdond/envsync/releases/download/v0.1.1/envsync-0.1.1-aarch64-apple-darwin.tar.gz"
    sha256 "9542b43db0255266c0f91fe54f54270ac8c8b75e9af7728326cb104303c645a1"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/vaibhavdond/envsync/releases/download/v0.1.1/envsync-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5311642ba820734df403f819a51ca9b53355794446767379432dc413483e3e60"
  end

  def install
    bin.install "envsync"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envsync --version")
  end
end
