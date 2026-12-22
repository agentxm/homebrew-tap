# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.58.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.58.0/axm-darwin-arm64"
      sha256 "682af73c42540a9040e6b563b8ec0098e1cb4f6e985ecd0d9c2f1fabf117212b"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.58.0/axm-darwin-x64"
      sha256 "d52cb63f64282a4a43e19fab857fb6fcf4f7fa4a8ba87e598b0aa705160ce519"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.58.0/axm-linux-arm64"
      sha256 "161a15b8490b670312b2f35cc78ca9e2c97791576fd6f268af24bcebd45f5b38"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.58.0/axm-linux-x64"
      sha256 "aaf111e2fc262551b47200aea5d5c96a489d405a603da939329b0182fda1c25d"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
