# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.54.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.54.0/axm-darwin-arm64"
      sha256 "a14dacb08f4df63b36f6c194248265f44be3ac2f244e56bcbe2af0018d833813"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.54.0/axm-darwin-x64"
      sha256 "47c1b18c01f409a189ec53cd4eb881eb1e176cb1fbf1ca32de17c76fbf3e3f09"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.54.0/axm-linux-arm64"
      sha256 "033b10c42791b26315eb84bc1f45396d3d4f4b2a2a5f2befc49709497f540867"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.54.0/axm-linux-x64"
      sha256 "0eb0b0af7caecc86325508601013ed031c69d32e6773e9ef9087045d57445b74"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
