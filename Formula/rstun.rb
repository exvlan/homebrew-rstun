class Rstun < Formula
  desc "Standalone STUN/TURN server (RFC 5389, optional RFC 5780 and RFC 8656)"
  homepage "https://github.com/exvlan/rstun"
  version "26.411.100"
  license "MPL-2.0"

  if OS.mac?
    # Release 只出 macOS x86_64（无 arm64 产物）：Apple Silicon 上走 Rosetta 2。
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.411.100/rstun-macos-x86_64-26.411.100.zip"
    sha256 "433e3aac4662cb24438d7b4fc747701b5d264e180174245a222e5ef759b7ab7a"
  elsif Hardware::CPU.arm?
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.411.100/rstun-linux-aarch64-26.411.100.zip"
    sha256 "7b37e643a449630cd09e66413fbb31f0bd1bd0f0d86ad73647c18a57390da662"
  else
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.411.100/rstun-linux-x86_64-26.411.100.zip"
    sha256 "8e63b534b369d79ae2b290de2919735003a5fe834caa12e1e4642d84c74e47a4"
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
