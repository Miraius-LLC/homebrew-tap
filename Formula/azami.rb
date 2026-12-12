class Azami < Formula
  desc "Coordinate coding agents in formations"
  homepage "https://github.com/Miraius-LLC/azami"
  version "0.0.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Miraius-LLC/azami/releases/download/v0.0.2/azami-aarch64-apple-darwin.tar.xz"
    sha256 "9352947127732824ac2c4e038535f87c501e48134b1fd0bf7f716389bc5c8d99"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Miraius-LLC/azami/releases/download/v0.0.2/azami-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "31557ab04c54c6d21db0956e40a29d40bed1231d5808cf63880290f676f67793"
  end

  def install
    bin.install "azami"
  end

  test do
    assert_equal "azami #{version}", shell_output("#{bin}/azami --version").strip
  end
end
