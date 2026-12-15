class Flint < Formula
  desc "Flint Pay command-line interface"
  homepage "https://withflintpay.com"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv1.0.0/flint_1.0.0_darwin_arm64.tar.gz"
      sha256 "ef49468a95ecea3e5bfdfcb4d171355d10d695fb2d83c64fd30ca394aaf0f8b5"
    else
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv1.0.0/flint_1.0.0_darwin_amd64.tar.gz"
      sha256 "8d1273b162d8bf8f747bdda50e312c1e5fff809f5e04d161f5696192c1c669d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv1.0.0/flint_1.0.0_linux_arm64.tar.gz"
      sha256 "70414a2a3446a8ed0b155722e2c4689abd970642583eb814f88204589a066de3"
    else
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv1.0.0/flint_1.0.0_linux_amd64.tar.gz"
      sha256 "b65dd3091302f3258d4f96c7fdeb498703a623f7e6d0bcb958e791099edf0d0e"
    end
  end

  def install
    bin.install "flint"
  end

  test do
    system "#{bin}/flint", "version", "--output", "json"
  end
end
