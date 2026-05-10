class Laddro < Formula
  desc "CLI for the Laddro Career API — tailor resumes, generate cover letters, export PDFs"
  homepage "https://laddro.com"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/laddro-app/laddro-career-cli/releases/download/v0.1.0/laddro-darwin-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/laddro-app/laddro-career-cli/releases/download/v0.1.0/laddro-darwin-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    url "https://github.com/laddro-app/laddro-career-cli/releases/download/v0.1.0/laddro-linux-x64.tar.gz"
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install Dir["laddro-*"].first => "laddro"
  end

  test do
    assert_match "Laddro Career API CLI", shell_output("#{bin}/laddro help")
  end
end
