# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.57.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.57.0/axm-darwin-arm64"
      sha256 "c5a2083fa096867d6db7da928b02e4c68560a2b2b5e961f17f122a35f8842131"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.57.0/axm-darwin-x64"
      sha256 "9e6b2ee0fc324bdfd70a2fa4227945790892377f33180a23ea2af5168eb63eeb"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.57.0/axm-linux-arm64"
      sha256 "524180949dbd78956a43878aea7b56f2222e21263fffe13fb6044e15710557b2"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.57.0/axm-linux-x64"
      sha256 "ea2d87df11bcab9173c734f6b7a622b6d642ac44274ea296d9d238433307de43"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
