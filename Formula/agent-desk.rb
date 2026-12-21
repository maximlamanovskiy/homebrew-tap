class AgentDesk < Formula
  desc "Local dashboard for Codex sessions, questions and assignments"
  homepage "https://github.com/maximlamanovskiy/agent-desk"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-arm64.tar.gz"
      sha256 "588473d3b2d196d1e388d22478c3ed056b6584e6a52a50c42b1eee062a204ac5"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-amd64.tar.gz"
      sha256 "2fde8ea36858682407dfbf2ddd840b43e64196fe13a3b6ba9bedb41a2795a794"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-arm64.tar.gz"
      sha256 "d1dd0675f4d8afc6ace45645af2d2b319a9e626d7d4788fad911a9d58f63405a"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-amd64.tar.gz"
      sha256 "db081c25a82ae9387549c8ae29f3e3bd2c33321cb33bb1647e5af376d385226b"
    end
  end

  def install
    bin.install Dir["bin/agent-desk-*"].fetch(0) => "agent-desk"
    libexec.install ".agents", "plugins"
    doc.install "THIRD_PARTY_NOTICES"
  end

  service do
    run [opt_bin/"agent-desk", "serve"]
    keep_alive true
    environment_variables PATH: std_service_path_env
  end

  test do
    assert_path_exists libexec/".agents/plugins/marketplace.json"
    assert_path_exists libexec/"plugins/agent-desk/.codex-plugin/plugin.json"
    command = OS.mac? ? "launchd" : "systemd"
    assert_match "serve", shell_output("#{bin}/agent-desk #{command}")
  end
end
