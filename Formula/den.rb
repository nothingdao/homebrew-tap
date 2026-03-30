class Den < Formula
  desc "Terminal wallet dashboard for Solana"
  homepage "https://github.com/nothingdao/den"
  version "0.1.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nothingdao/den/releases/download/v#{version}/den-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "eaee51e7c62947251f101009ad0370c2e690e625b663a95c6b703756fbaeeb2d"
    else
      url "https://github.com/nothingdao/den/releases/download/v#{version}/den-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "acf71a3782abe7317db7a0788b49f240800b21da89bec0dc6cb57430c2e35025"
    end
  end

  def install
    bin.install "den"
  end

  test do
    assert_match "Den Wallet CLI", shell_output("#{bin}/den --help")
  end
end
