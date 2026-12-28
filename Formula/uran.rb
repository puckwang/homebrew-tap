# url、version、sha256 由 puckwang/uran 的 release workflow 在每次釋出後更新
class Uran < Formula
  desc "Run AI agents in a sandboxed container environment"
  homepage "https://github.com/puckwang/uran"
  url "https://github.com/puckwang/uran/releases/download/v0.10.0/uran-macos-arm64.tar.gz"
  version "0.10.0"
  sha256 "10045bdb993a69f9ffac0a0304f0d9e9f705a61c8a3e0c7a2f25b7352749fc03"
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
