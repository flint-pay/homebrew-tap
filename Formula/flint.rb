class Flint < Formula
  desc "Flint Pay command-line interface"
  homepage "https://withflintpay.com"
  version "0.24.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv0.24.0/flint_0.24.0_darwin_arm64.tar.gz"
      sha256 "e98a5f4b1931ea0c0fed2e427d85be04b616169e6ea6f1a5346229dbc1e44a12"
    else
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv0.24.0/flint_0.24.0_darwin_amd64.tar.gz"
      sha256 "36483991c3efaf0d5f8cfcdff704ab989dc5a48765d6d71eb046016709fe1a54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv0.24.0/flint_0.24.0_linux_arm64.tar.gz"
      sha256 "6c0c2b3cebdbc346a451fd770ceee0a64ff70a5c26dd960003bfac43badcaeb3"
    else
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv0.24.0/flint_0.24.0_linux_amd64.tar.gz"
      sha256 "b82e4ea4d8070ce1d8276732e581954cbdc1e8e800d711a6a02b5f4f134cb31a"
    end
  end

  def install
    bin.install "flint"
  end

  test do
    system "#{bin}/flint", "version", "--output", "json"
  end
end
