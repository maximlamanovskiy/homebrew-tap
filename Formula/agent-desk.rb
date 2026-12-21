class AgentDesk < Formula
  desc "Local dashboard for Codex sessions, questions and assignments"
  homepage "https://github.com/maximlamanovskiy/agent-desk"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-arm64.tar.gz"
      sha256 "38234258695f73b727d5b812e72a93fafeed827b8066114713d50c3ac9740da9"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-amd64.tar.gz"
      sha256 "1cc91c5d2eec05a9844849383989dd840caf06dfddbd99ae5f378354a0b02da7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-arm64.tar.gz"
      sha256 "fa115cef40ef6ad72b79d24bbd69c22b518b86a54360f0d4659e575581b11537"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-amd64.tar.gz"
      sha256 "a772a44bc5245dfe86e76862944ddd9c6849faa1ec5d0ffd2e3effd18d5e430d"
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
