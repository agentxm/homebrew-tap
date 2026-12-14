# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.54.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.54.1/axm-darwin-arm64"
      sha256 "7bfc54eb15684675ac16a50f1eda0ceb084bcc9378ce45372b09fbd226d6ff76"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.54.1/axm-darwin-x64"
      sha256 "6d817d80e1055d7c109975bc0348fac9a9dfc8d18fa699327bc598755f77a250"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.54.1/axm-linux-arm64"
      sha256 "606b80817c36d58adb4ab2c927fb227405ace3285d4047ea650f333c813bf8ab"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.54.1/axm-linux-x64"
      sha256 "51112d81c0b3344a0e99458f77cb4f1f4e6c22a7d8da94aa61f8f8a1bc2f77b7"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
