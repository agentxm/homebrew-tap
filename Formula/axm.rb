# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.57.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.57.1/axm-darwin-arm64"
      sha256 "7a26440601e30189718e19c9be2e23de732696f2f6f5655cdd559d5e0f189e6b"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.57.1/axm-darwin-x64"
      sha256 "1db68263828062adae7563b3b61483dbaee65d2b3111c0407e515f06670fff0f"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.57.1/axm-linux-arm64"
      sha256 "88d1caac0cc39d81227a9bc7274dc329d55a22fe108dcb1e5af8de6448b9733f"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.57.1/axm-linux-x64"
      sha256 "94b1970577c767ab7f25b4897c97989278b9ff6d9ba5a07b62a3dcb67d9177ce"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
