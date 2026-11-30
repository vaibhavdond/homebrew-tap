class Envsync < Formula
  desc "Detect and repair development environment drift"
  homepage "https://github.com/vaibhavdond/envsync"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/vaibhavdond/envsync/releases/download/v0.1.0/envsync-0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "3ebb897f1cea6e921a8e5817c4daede59cbca6a979f8be96d5ca0f543bde2bcd"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/vaibhavdond/envsync/releases/download/v0.1.0/envsync-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1725871a364b7ccb07c24dee526c27ce50f63099152889ad836ee239108234d1"
  end

  def install
    bin.install "envsync"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envsync --version")
  end
end
