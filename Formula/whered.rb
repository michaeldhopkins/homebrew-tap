class Whered < Formula
  desc "One command that says where a Mac's disk space went"
  homepage "https://github.com/michaeldhopkins/whered"
  url "https://github.com/michaeldhopkins/whered/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/michaeldhopkins/whered.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whered --version")
  end
end
