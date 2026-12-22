# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.60.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.60.0/axm-darwin-arm64"
      sha256 "802ce6f973fe2d434906cb7a7ed3ac9cd79c34a9b5ea1d689fb5b8f8d4b8afe8"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.60.0/axm-darwin-x64"
      sha256 "223507622c284d915da0425444b64393b479b5ae2fb62703366756c500133fc1"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.60.0/axm-linux-arm64"
      sha256 "0c251d2dea07a0fcf5bfcb59b9d45c4637cdf2c96b52c235a852fafeb557ed76"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.60.0/axm-linux-x64"
      sha256 "8d0f070f4f2c074bc02952d9fcfb7be3c08cbe709acdb4526b2e99844c901186"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
