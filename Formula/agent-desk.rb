class AgentDesk < Formula
  desc "Local dashboard for Codex sessions, questions and assignments"
  homepage "https://github.com/maximlamanovskiy/agent-desk"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-arm64.tar.gz"
      sha256 "2b6a66a196869eb7b54e05251d066f40a97de8c58acbbbc1befd6501b4d50043"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-amd64.tar.gz"
      sha256 "2d14c533194103e7dd9e509f1c9ddcf42757137573c836c52e11e5246e70d2e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-arm64.tar.gz"
      sha256 "e7387cad0ce848ed55832e8f925fc11fe722477a408414d97d928ae743e89ed6"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-amd64.tar.gz"
      sha256 "1dad71345962a6c1e4eb006f3eea4c2dacf73ae522f6add59b7bc706fb457035"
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
