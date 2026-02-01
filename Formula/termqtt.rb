class Termqtt < Formula
  desc "Terminal MQTT client"
  homepage "https://github.com/headcrest/termqtt"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/headcrest/termqtt/releases/download/v0.1.0/termqtt-macos-arm64.zip"
      sha256 "<arm64-sha256>"
    else
      url "https://github.com/headcrest/termqtt/releases/download/v0.1.0/termqtt-macos-x64.zip"
      sha256 "<x64-sha256>"
    end
  end

  def install
    bin.install "termqtt"
    libexec.install "parser.worker.js"
    (bin/"termqtt").write_env_script libexec/"termqtt",
      OTUI_TREE_SITTER_WORKER_PATH: libexec/"parser.worker.js"
  end

  def caveats
    "Runs as: termqtt"
  end
end
