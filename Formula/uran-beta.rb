# uran 的測試版：在本機編譯 feature/beta 分支的最新內容，沒有編譯好的版本可下載。
# 指令同樣是 uran，不能和正式版同時連結。安裝與更新見 README
class UranBeta < Formula
  desc "Run AI agents in a sandboxed container environment (beta)"
  homepage "https://github.com/puckwang/uran"
  license "Apache-2.0"
  head "https://github.com/puckwang/uran.git", branch: "feature/beta"

  depends_on "rust" => :build

  on_macos do
    depends_on arch: :arm64
  end

  conflicts_with "uran", because: "both install a `uran` binary"

  def install
    system "cargo", "install", *std_cargo_args(path: "core")
  end

  test do
    assert_match "uran ", shell_output("#{bin}/uran --version")
  end
end
