# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.55.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.55.0/axm-darwin-arm64"
      sha256 "fa1fe42d7d5903ae3f29c68eac9f581bd515af287447ff929be1a4940d091aec"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.55.0/axm-darwin-x64"
      sha256 "d026961fd63137bfbf75492da081cb95ff7f9e45c60386eaa11740a76f0f3a2a"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.55.0/axm-linux-arm64"
      sha256 "ee8216289c3cb652e5af57fc635d7595e2d599a8e2550a6e4bb50dd5fbfb2c61"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.55.0/axm-linux-x64"
      sha256 "831b05b90d18eabff5493a09264bd76c4e55304c85aebff644b063179daae59f"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
