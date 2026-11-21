class Flint < Formula
  desc "Flint Pay command-line interface"
  homepage "https://withflintpay.com"
  version "0.22.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv0.22.0/flint_0.22.0_darwin_arm64.tar.gz"
      sha256 "d14ea6aa1af059cb2e7e670ecb697982e2610412da2ef1bfe6d4d75df7a473f0"
    else
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv0.22.0/flint_0.22.0_darwin_amd64.tar.gz"
      sha256 "d11a1050dff90b6c8d791f2f7edaedcb7726b50265926dc91d7a2586cb5e139b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv0.22.0/flint_0.22.0_linux_arm64.tar.gz"
      sha256 "068fe7a7898ce45c000d216aa69bf90daff928482db0e324e7f1ea1455b8b1f6"
    else
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv0.22.0/flint_0.22.0_linux_amd64.tar.gz"
      sha256 "928507b1ca2b0f28a4dfbfebd993b3123f8eac71d8232f35550e88b925928e1b"
    end
  end

  def install
    bin.install "flint"
  end

  test do
    system "#{bin}/flint", "version", "--output", "json"
  end
end
