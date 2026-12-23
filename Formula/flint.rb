class Flint < Formula
  desc "Flint Pay command-line interface"
  homepage "https://withflintpay.com"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv2.0.0/flint_2.0.0_darwin_arm64.tar.gz"
      sha256 "4c9fda0c7783ce714beefea76b774fc948af318dcd8750819acd180739f8cb83"
    else
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv2.0.0/flint_2.0.0_darwin_amd64.tar.gz"
      sha256 "f2c16a9a461e587ae3892bca57cc44a7c31e7b65577e50717200894c87aa610f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv2.0.0/flint_2.0.0_linux_arm64.tar.gz"
      sha256 "210e3bffa582696df8bae5a042ebc034398560b26a3b51dba45b6d630c211011"
    else
      url "https://github.com/flint-pay/flint-cli/releases/download/cli%2Fv2.0.0/flint_2.0.0_linux_amd64.tar.gz"
      sha256 "368ff529bb1f22fc5cd2abeeade1e77723c63903bc97c3c426596fdd8bb4687e"
    end
  end

  def install
    bin.install "flint"
  end

  test do
    system "#{bin}/flint", "version", "--output", "json"
  end
end
