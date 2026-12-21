class Docrush < Formula
  desc "Taiwan invoice parser for bookkeepers — QR decode, bank statement import, journal export"
  homepage "https://shiftline-tw.github.io/docrush/"
  url "https://github.com/shiftline-tw/docrush/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "7717420e0173c4e9b71693873cd6501d721589ed645a67f97916f44c3ecdb5c2"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "docrush", shell_output("#{bin}/docrush --help")
  end
end
