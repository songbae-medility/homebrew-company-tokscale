class CompanyTokscale < Formula
  desc "Internal collector CLI for Medility AI usage monitoring"
  homepage "https://github.com/songbae-medility/agent-usage-monitor"
  version "0.1.0"
  url "https://raw.githubusercontent.com/songbae-medility/homebrew-company-tokscale/main/dist/company-tokscale-0.1.0-darwin-arm64.tar.gz"
  sha256 "5476fcc88841c0ebc2ff4948ca285d7304a6942cc504f593ff98fdf8acb374aa"

  def install
    odie "company-tokscale Homebrew bootstrap is currently prepared for Apple Silicon macOS only." unless Hardware::CPU.arm?
    bin.install Dir["**/bin/company-tokscale"].first
  end

  def caveats
    <<~EOS
      Next steps:
        company-tokscale login
        company-tokscale status
    EOS
  end

  test do
    assert_match "company-tokscale", shell_output("#{bin}/company-tokscale --version")
  end
end
