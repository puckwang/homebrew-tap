# url、version、sha256 由 puckwang/uran 的 release workflow 在每次釋出後更新
class Uran < Formula
  desc "Run AI agents in a sandboxed container environment"
  homepage "https://github.com/puckwang/uran"
  url "https://github.com/puckwang/uran/releases/download/v0.9.0/uran-macos-arm64.tar.gz"
  version "0.9.0"
  sha256 "bebb28f753ddfa3a4ca76c40ca5ac8a7307ce5858230f9b75b79b07a59c695f4"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "uran"
    doc.install "THIRD-PARTY-LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uran --version")
  end
end
