class LogosMcp < Formula
  desc "Cross-tool memory and continuity for AI coding agents, over MCP"
  homepage "https://github.com/Coder8124/logos"
  version "0.5.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.12/logos_v0.5.12_darwin_arm64.tar.gz"
      sha256 "e566f796f8ff2a7300cd17a52079e2db0b3161fd4fd61a66cec9d3fdc0cb9514"
    end
    on_intel do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.12/logos_v0.5.12_darwin_amd64.tar.gz"
      sha256 "d361ce14bda81666bdb61941307edce22e998bf01fdf48653b7e02157b14d44d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.12/logos_v0.5.12_linux_arm64.tar.gz"
      sha256 "96ebc1f2a3b1395d61de36d8e575088552070257dfcbf092cc920fc4b070a63d"
    end
    on_intel do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.12/logos_v0.5.12_linux_amd64.tar.gz"
      sha256 "d1f90ae5fbaadfd61e4d8047696b14b831a5757c1d10ea30898ae06ab6342a08"
    end
  end

  def install
    bin.install "logos"
  end

  def caveats
    <<~EOS
      Connect every MCP host on this machine to one vault:
        logos setup

      Hosts are wired to #{opt_bin}/logos, which keeps working after
      `brew upgrade logos-mcp`. Update with brew, not `logos update`.
    EOS
  end

  test do
    assert_match "logos v#{version}", shell_output("#{bin}/logos --version")
  end
end
