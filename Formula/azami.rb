class Azami < Formula
  desc "Coordinate coding agents in formations"
  homepage "https://github.com/Miraius-LLC/azami"
  url "ssh://git@github.com/Miraius-LLC/azami.git",
      tag:      "v0.0.1",
      revision: "674f8398d9412a79681ad6b215f54618686cfae4"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "apps/azami")
  end

  test do
    assert_match "0.0.1", shell_output("#{bin}/azami --version")
  end
end
