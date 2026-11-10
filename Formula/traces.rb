# typed: false
# frozen_string_literal: true

class Traces < Formula
  desc "Traces CLI"
  homepage "https://github.com/market-dot-dev/traces"
  version "0.6.46"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.46/traces-darwin-x64"
      sha256 "862e8e68612d78c620c05008a2a69cbecdafd52c85245d08033997e275360cfc"

      def install
        bin.install "traces-darwin-x64" => "traces"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.46/traces-darwin-arm64"
      sha256 "b21981c3c1c50b65d826ca2d5f80213900cfcf6884ffd36cd9283330a7ee7adf"

      def install
        bin.install "traces-darwin-arm64" => "traces"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.46/traces-linux-x64"
      sha256 "7b75528762ef3e98a771b48fb86d7fc67e8abf9bc655c8d9aaef859048c7571f"
      def install
        bin.install "traces-linux-x64" => "traces"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.46/traces-linux-arm64"
      sha256 "6206c16e06b61391cfa75315a67bf587a18fc0b96edeb2aa70b3cf662bda43bf"
      def install
        bin.install "traces-linux-arm64" => "traces"
      end
    end
  end
end
