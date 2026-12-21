class Docrush < Formula
  desc "Taiwan invoice parser for bookkeepers — QR decode, bank statement import, journal export"
  homepage "https://shiftline-tw.github.io/docrush/"
  url "https://github.com/shiftline-tw/docrush/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "00725ff2da53500798c85c7c1263f6300634f379452579d5e5af467505e2a972"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "docrush", shell_output("#{bin}/docrush --help")
  end
end
