class AgentDesk < Formula
  desc "Local dashboard for Codex sessions, questions and assignments"
  homepage "https://github.com/maximlamanovskiy/agent-desk"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-arm64.tar.gz"
      sha256 "4a3fb5f18c48708acff7b363e7059d1845bc3c8eca521119891900a6ce2b43ed"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-amd64.tar.gz"
      sha256 "03b24e3ee3c6b7955d2895ec549030d7f7632fdbc3bf750005cf5444a33d3e4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-arm64.tar.gz"
      sha256 "7c5fd50df57baa89975863ac40e48bca312421be06a0e61762f232eb6810176d"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-amd64.tar.gz"
      sha256 "7cf37a46ba4529d0a7f5b3c227c9cfa7e902e458adee02ae1b968bc6391bb67f"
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
