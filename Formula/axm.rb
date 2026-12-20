# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.57.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.57.2/axm-darwin-arm64"
      sha256 "cc77704bfa977bdcdc9e12f4f6adf3487a56f4d08e2e1762ea2e18613d488ba8"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.57.2/axm-darwin-x64"
      sha256 "9a36cd0271a03bd49a6b977bc3034ce1fdb413e5aba628215c2496286ecd7a66"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.57.2/axm-linux-arm64"
      sha256 "7e19110bbc2dfc9fa473e4d28d6d3534b6fea4f9d9980f73bf2047c45ecfae0f"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.57.2/axm-linux-x64"
      sha256 "0f2e3b7b515ac08a6ca6cf49957e39a036b7d39d289e797c1274d3df2cbe7262"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
