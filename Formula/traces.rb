# typed: false
# frozen_string_literal: true

class Traces < Formula
  desc "Traces CLI"
  homepage "https://github.com/market-dot-dev/traces"
  version "0.6.49"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.49/traces-darwin-x64"
      sha256 "1fde0dc2f75ecf76831729bd79a05dafaf09fc810d271b9cd923ad0094c6cd81"

      def install
        bin.install "traces-darwin-x64" => "traces"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.49/traces-darwin-arm64"
      sha256 "363713b7bd6e77aa7dcae302e6ababac52e4bc035f7acb7c78115c39345eb4e3"

      def install
        bin.install "traces-darwin-arm64" => "traces"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.49/traces-linux-x64"
      sha256 "dfc4956923b7fc6f94097bb378533207f4456337dfdb8cf7e20ad9ff00e4eea3"
      def install
        bin.install "traces-linux-x64" => "traces"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.49/traces-linux-arm64"
      sha256 "51241a94deb5db4f55c243e04d9ed9b7aea28bd0dd14fdf2e65268a9b343f10f"
      def install
        bin.install "traces-linux-arm64" => "traces"
      end
    end
  end
end
