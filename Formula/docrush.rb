class Docrush < Formula
  desc "Taiwan invoice parser for bookkeepers — QR decode, bank statement import, journal export"
  homepage "https://shiftline-tw.github.io/docrush/"
  url "https://github.com/shiftline-tw/docrush/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "992a75ff5f6025520d22d87a8a41caa1e6c484c9e3ca478c42e03242e1961fa2"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "docrush", shell_output("#{bin}/docrush --help")
  end
end
