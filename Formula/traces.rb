# typed: false
# frozen_string_literal: true

class Traces < Formula
  desc "Traces CLI"
  homepage "https://github.com/market-dot-dev/traces"
  version "0.6.47"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.47/traces-darwin-x64"
      sha256 "93d9927b75b656cb520ea934c37396b44c5fc62784306bc12199a0335e4b607c"

      def install
        bin.install "traces-darwin-x64" => "traces"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.47/traces-darwin-arm64"
      sha256 "008717464abc8ededa5c8716baa3ba98d7644abf8b629f33296029c9971eed89"

      def install
        bin.install "traces-darwin-arm64" => "traces"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.47/traces-linux-x64"
      sha256 "fdb339542d66376a34142be57c45f95328beb23af9633da1c5156d8418a4c8fc"
      def install
        bin.install "traces-linux-x64" => "traces"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.47/traces-linux-arm64"
      sha256 "241ba4aecd8289532a968b193256aa65a554618a736f53cb970869cec4b0d512"
      def install
        bin.install "traces-linux-arm64" => "traces"
      end
    end
  end
end
