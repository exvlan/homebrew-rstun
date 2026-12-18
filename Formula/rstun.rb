class Rstun < Formula
  desc "Standalone STUN/TURN server (RFC 5389, optional RFC 5780 and RFC 8656)"
  homepage "https://github.com/exvlan/rstun"
  version "26.410.109"
  license "MPL-2.0"

  if OS.mac?
    # Release 只出 macOS x86_64（无 arm64 产物）：Apple Silicon 上走 Rosetta 2。
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.109/rstun-macos-x86_64-26.410.109.zip"
    sha256 "94976d676e51bd247fc37225c41bb9ba07b60a76c3bd08f86d2c77a5ad0bfc3e"
  elsif Hardware::CPU.arm?
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.109/rstun-linux-aarch64-26.410.109.zip"
    sha256 "0d3fa74dc2d01bdcc759d7efb9d6c7aa34ecb0f3327e2c0423fab24cd9b19242"
  else
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.109/rstun-linux-x86_64-26.410.109.zip"
    sha256 "17df6c344fb670046bef169491f335a02c6d68820161922eb656b38767e1362a"
  end

  def install
    bin.install "rstun"
  end

  def caveats
    <<~EOS
      这是 lean 构建：STUN + TURN(UDP/TCP) + TURN REST 临时凭据 + 带宽配额。
      要 turns:(TLS) 与 DTLS，用 Release 的 rstun-full-<platform>-<version>.zip，
      或容器镜像 ghcr.io/exvlan/rstun（full 构建）。
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rstun --version")
    assert_match "--turn-bandwidth", shell_output("#{bin}/rstun server --help")
  end
end
