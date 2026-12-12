# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.53.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.53.4/axm-darwin-arm64"
      sha256 "6fef75309025c5964322dd8548c207c7213c9a12ba26fa6db44dae75c6d509cf"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.53.4/axm-darwin-x64"
      sha256 "2a29f469872460d940160a3947245948b75de90e50e9f059d7f8e84b5932ff79"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.53.4/axm-linux-arm64"
      sha256 "2aafbfaa45c6f2eb9357e589b8ee2bd199485b4d5d4d87a6f91baeecfda58ee6"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.53.4/axm-linux-x64"
      sha256 "771bb70ffb0e82386ddc31067bb55db6c6c592fa61be8bce60c6b1d710e7cda2"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
