class Qratum < Formula
  desc "Local-first vault and refinery for AI coding sessions"
  homepage "https://qratum.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/edictum-ai/qratum/releases/download/v0.1.0/qratum_0.1.0_darwin_amd64.tar.gz"
      sha256 "6a5f2d6c592d9a06f9ee5490d1c841fba79c3909fd368e91ee142fa5796fc827"
    end
    on_arm do
      url "https://github.com/edictum-ai/qratum/releases/download/v0.1.0/qratum_0.1.0_darwin_arm64.tar.gz"
      sha256 "9c1539014fac860be0cbd158ec9fc43e281406f34e51ebc3c4f68b4bf573bf6f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edictum-ai/qratum/releases/download/v0.1.0/qratum_0.1.0_linux_amd64.tar.gz"
      sha256 "2ec28ada7e9d3100c155eb89c3e561705057270024b362ee506d5972997ad8da"
    end
    on_arm do
      url "https://github.com/edictum-ai/qratum/releases/download/v0.1.0/qratum_0.1.0_linux_arm64.tar.gz"
      sha256 "8a569b0fd0f2234bebe271a966a1dd15854547ab1772dd20bba150371b85a1c0"
    end
  end

  def install
    bin.install "qrt"
  end

  test do
    system "#{bin}/qrt", "--version"
  end
end
