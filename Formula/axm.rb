# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.59.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.59.0/axm-darwin-arm64"
      sha256 "9da9ee814b9f0ec633edca52b92c07bc74c503869e5de11a949fcb5296b83600"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.59.0/axm-darwin-x64"
      sha256 "925fd53a599f9532e72902bea0840291bf3b9f64de6c004ea80f8c1a73113ec6"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.59.0/axm-linux-arm64"
      sha256 "06fa7b644ea04eb3a596fcc2d3baad97f3a933c1f05783c219f912e43d2f8e1a"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.59.0/axm-linux-x64"
      sha256 "befb2764d3c7ee670d16d24c94a50233c2cbfbf94de73f2862186ea9744523b1"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
