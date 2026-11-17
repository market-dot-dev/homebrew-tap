# typed: false
# frozen_string_literal: true

class Traces < Formula
  desc "Traces CLI"
  homepage "https://github.com/market-dot-dev/traces"
  version "0.6.48"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.48/traces-darwin-x64"
      sha256 "98894b908305357c871af5332fb32aaa877e5f0a13a0033bff524abaabd26a99"

      def install
        bin.install "traces-darwin-x64" => "traces"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.48/traces-darwin-arm64"
      sha256 "69785fdcfe544ef38fd1785b1c0c7c77f8fd40db6a049eec65f36bd77bd767a0"

      def install
        bin.install "traces-darwin-arm64" => "traces"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.48/traces-linux-x64"
      sha256 "3bdda97e37fe2e07a36ef027ceaae976342fc8c6a6a766af93b102b04c4e24fc"
      def install
        bin.install "traces-linux-x64" => "traces"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/market-dot-dev/traces-binaries/releases/download/v0.6.48/traces-linux-arm64"
      sha256 "b32c2a2af2a3ef65d483f21313b660a7b2fe073365322844b98439662df5605e"
      def install
        bin.install "traces-linux-arm64" => "traces"
      end
    end
  end
end
