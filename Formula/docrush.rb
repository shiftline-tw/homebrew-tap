class Docrush < Formula
  desc "Taiwan invoice parser for bookkeepers — QR decode, bank statement import, journal export"
  homepage "https://shiftline-tw.github.io/docrush/"
  url "https://github.com/shiftline-tw/docrush/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "b28e18e2d77876690430a668f1847e741870b69781d66d39f272c1414796bc4a"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "docrush", shell_output("#{bin}/docrush --help")
  end
end
