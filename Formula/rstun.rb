class Rstun < Formula
  desc "Standalone STUN/TURN server (RFC 5389, optional RFC 5780 and RFC 8656)"
  homepage "https://github.com/exvlan/rstun"
  version "26.410.111"
  license "MPL-2.0"

  if OS.mac?
    # Release 只出 macOS x86_64（无 arm64 产物）：Apple Silicon 上走 Rosetta 2。
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.111/rstun-macos-x86_64-26.410.111.zip"
    sha256 "0134e142b4112bbfdbe12b325751261a1f86c3f0e0df07aea1e05a681db73fdf"
  elsif Hardware::CPU.arm?
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.111/rstun-linux-aarch64-26.410.111.zip"
    sha256 "14a676b3f796150771066ea85ccbce56b6c92d14359043df945e4d88481d0d29"
  else
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.111/rstun-linux-x86_64-26.410.111.zip"
    sha256 "8f8c03fb56205cc97088ed1ff3510941d05b1e4dd8aebfc65914f0afe3191236"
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
