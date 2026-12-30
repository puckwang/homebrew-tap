# uran 的測試版 (GitHub 的 prerelease)，指令同樣是 uran，不能和正式版同時連結。
# release workflow 不更新這個檔案：每次發測試版後自行改 version 與 sha256
class UranBeta < Formula
  desc "Run AI agents in a sandboxed container environment (beta)"
  homepage "https://github.com/puckwang/uran"
  url "https://github.com/puckwang/uran/releases/download/v0.12.0-beta.1/uran-macos-arm64.tar.gz"
  version "0.12.0-beta.1"
  sha256 "09c0a4aaabdbf6ca77333059d5e88c1a1aae39b89b6d9ef3fadb8b42b6276467"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  conflicts_with "uran", because: "both install a `uran` binary"

  def install
    bin.install "uran"
    doc.install "THIRD-PARTY-LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uran --version")
  end
end
