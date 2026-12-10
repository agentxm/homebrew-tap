# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.53.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.53.3/axm-darwin-arm64"
      sha256 "dfe942aafc88935fceda8d49ee5a177f88794d0db07085ff20f2b647c412c873"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.53.3/axm-darwin-x64"
      sha256 "00bd47bad11b73181b8cf2133f63639f571c5b23ce4f42567aecaaf595b59467"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.53.3/axm-linux-arm64"
      sha256 "9905e2b8a5cf93be057de4e948b47422d496f4b3a6150493f7b20d428467d25a"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.53.3/axm-linux-x64"
      sha256 "87d4b0280e182877f918b2e405988ff4cfe60499e19857c43bbd8d598de2ace8"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
