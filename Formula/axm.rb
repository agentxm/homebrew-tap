# typed: false
# frozen_string_literal: true

class Axm < Formula
  desc "Open extension manager for AI coding agents"
  homepage "https://axm.sh"
  version "0.56.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.axm.sh/cli-v0.56.0/axm-darwin-arm64"
      sha256 "d614039111d03be0ff523408277c47498d2eb1482244665065bbfc76b1e6d9c1"

      def install
        bin.install "axm-darwin-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.56.0/axm-darwin-x64"
      sha256 "00046a720271a036b86b8976d9e61a5c64e557c67f712e95de690dad350a040b"

      def install
        bin.install "axm-darwin-x64" => "axm"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.axm.sh/cli-v0.56.0/axm-linux-arm64"
      sha256 "b9b8de29ccedecaf2dccb193e6319be88731b8adc1c4ee64fc4fa50ee9eab1c2"

      def install
        bin.install "axm-linux-arm64" => "axm"
      end
    end

    on_intel do
      url "https://releases.axm.sh/cli-v0.56.0/axm-linux-x64"
      sha256 "405a84799b8677a8cc19733cfb35475d4b68ba7e7129bf4abd9c4a342bb5f0ba"

      def install
        bin.install "axm-linux-x64" => "axm"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axm --version")
  end
end
