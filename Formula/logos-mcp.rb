class LogosMcp < Formula
  desc "Cross-tool memory and continuity for AI coding agents, over MCP"
  homepage "https://github.com/Coder8124/logos"
  version "0.5.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.11/logos_v0.5.11_darwin_arm64.tar.gz"
      sha256 "f834dd20c3969f76235e303c9238aada8cbfd62618bef5a1e97cb1ffcf1498d4"
    end
    on_intel do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.11/logos_v0.5.11_darwin_amd64.tar.gz"
      sha256 "65921c28f1725aa76005162abdea02749931eb4480c32b46cd88e7195fc51246"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.11/logos_v0.5.11_linux_arm64.tar.gz"
      sha256 "bce5a81d16aeaed86c3842396a804d0bbba10c319e4efea67673a2ecccec984f"
    end
    on_intel do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.11/logos_v0.5.11_linux_amd64.tar.gz"
      sha256 "21d723d1e8814366a3c333191733914d71a1271859919062a024c36b6f262df5"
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
