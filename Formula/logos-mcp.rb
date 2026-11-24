class LogosMcp < Formula
  desc "Cross-tool memory and continuity for AI coding agents, over MCP"
  homepage "https://github.com/Coder8124/logos"
  version "0.5.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.10/logos_v0.5.10_darwin_arm64.tar.gz"
      sha256 "d7694b04946b59d769830f75b6e23b78f71396ed80ef8995c92d5d4ea2b6555a"
    end
    on_intel do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.10/logos_v0.5.10_darwin_amd64.tar.gz"
      sha256 "19437cd8a976efa6a79a8ba2696321a0dcd8c0de9bf4580866a7543b6b9e37e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.10/logos_v0.5.10_linux_arm64.tar.gz"
      sha256 "1d47610836c13e691b56d56bf0fbe8fe02231fbb608513d24602a5588a18868b"
    end
    on_intel do
      url "https://github.com/Coder8124/logos/releases/download/v0.5.10/logos_v0.5.10_linux_amd64.tar.gz"
      sha256 "457b33d4282a05581143db58f58fc07c9ed640fed050bbc0e24ca11d32f16830"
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
