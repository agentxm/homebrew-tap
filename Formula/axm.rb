# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.57.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.57.3/axm-darwin-arm64"
      sha256 "5a836dca9d1b2774dcb5a7e32a6fdf436fbe09de7c4d37f37cf2a6cef2e5e4a9"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.57.3/axm-darwin-x64"
      sha256 "e2248c145a4218a5b36e5ff22bab325058ba1e1e81e23e512249218a0fcfdfd1"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.57.3/axm-linux-arm64"
      sha256 "c66ebbc2e673d8b9f4d0b6624f0b7e191968dcbe98547a67bbb903024d03f04e"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.57.3/axm-linux-x64"
      sha256 "1c7c94d1009c4b2864144a7782a7b7924adaade42850e7e4c741f9a6da5aeb7e"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
