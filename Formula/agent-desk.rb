class AgentDesk < Formula
  desc "Local dashboard for Codex sessions, questions and assignments"
  homepage "https://github.com/maximlamanovskiy/agent-desk"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-arm64.tar.gz"
      sha256 "1c32ea8fd6a6c0d99d6f9a7157ae5b560ccff3cd1e1654ce7e46c370eb2843c6"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-darwin-amd64.tar.gz"
      sha256 "42a8f88650c7053ce3bd545983ed73c2ed3a728fcb22274798d681a3c4bcd419"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-arm64.tar.gz"
      sha256 "38ef522902d9fc2a2b8b90de45b2fce3ef5f73668a0a7c148e236aeb62797bdc"
    end

    on_intel do
      url "https://github.com/maximlamanovskiy/agent-desk/releases/download/v#{version}/agent-desk-v#{version}-linux-amd64.tar.gz"
      sha256 "8f373860a1176c4b7584f26ca47c4a6eac57a2ceec7425feee9a74e16db1eae3"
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
