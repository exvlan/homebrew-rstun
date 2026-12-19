class Rstun < Formula
  desc "Standalone STUN/TURN server (RFC 5389, optional RFC 5780 and RFC 8656)"
  homepage "https://github.com/exvlan/rstun"
  version "26.410.110"
  license "MPL-2.0"

  if OS.mac?
    # Release 只出 macOS x86_64（无 arm64 产物）：Apple Silicon 上走 Rosetta 2。
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.110/rstun-macos-x86_64-26.410.110.zip"
    sha256 "806e17c92669e12297305a144ff470e9fe21a647b3c4bd815f33e9f0cfe52d4b"
  elsif Hardware::CPU.arm?
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.110/rstun-linux-aarch64-26.410.110.zip"
    sha256 "b461bbaf2ad66c6425d17543d2b7ab4b55e24405b7d07514dc1d95060aa4ccc4"
  else
    url "https://github.com/exvlan/rstun/releases/download/rstun-v26.410.110/rstun-linux-x86_64-26.410.110.zip"
    sha256 "f4494da41b641fd786fe93c01912678eaf61e037047f9a0278905e9216231de4"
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
