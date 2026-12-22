class Docrush < Formula
  desc "Taiwan invoice parser for bookkeepers — QR decode, bank statement import, journal export"
  homepage "https://shiftline-tw.github.io/docrush/"
  url "https://github.com/shiftline-tw/docrush/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "53d4ff7d0331101aebbd320fe584cf22281b26dbe39cb5eaa11ae70ae657a68e"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "docrush", shell_output("#{bin}/docrush --help")
  end
end
