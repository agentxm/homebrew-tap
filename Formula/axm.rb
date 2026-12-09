# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.53.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.53.2/axm-darwin-arm64"
      sha256 "bcce6ac8aae8efdb10cfbf17a603b038d76b264e1b5eeca674b8c18aa31ad5d3"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.53.2/axm-darwin-x64"
      sha256 "b4d0bd64ae9e544570aa5416a0ae7b04bf3f7b92aca530f78d81711afe5429f3"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.53.2/axm-linux-arm64"
      sha256 "167992d9c59ae4fd940fcca690f80adb67487044fa58389762e2aa4634eea8fa"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.53.2/axm-linux-x64"
      sha256 "2383fa289420b945b5ddd112080a766dee649f897d72157061fa2c15fe60d554"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
