class Rstun < Formula
  desc "Standalone STUN/TURN server (RFC 5389, optional RFC 5780 and RFC 8656)"
  homepage "https://github.com/exvlan/rstun"
  version "26.410.108"
  license "MPL-2.0"

  if OS.mac?
    # Release 只出 macOS x86_64（无 arm64 产物）：Apple Silicon 上走 Rosetta 2。
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.108/rstun-macos-x86_64-26.410.108.zip"
    sha256 "83b97c89b7b446949cacf11980b5070636f1e32536fa63336117856b5840daf9"
  elsif Hardware::CPU.arm?
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.108/rstun-linux-aarch64-26.410.108.zip"
    sha256 "2e231f14ceb26170608e9a03b5c6d1ddee2ffe25c3a264f4b1e869c752d21050"
  else
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.108/rstun-linux-x86_64-26.410.108.zip"
    sha256 "5ea6179173288c1c20d5ac6bebbf10a4ad3e77a2f5a7a60fcb5eddb4315b0d55"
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
