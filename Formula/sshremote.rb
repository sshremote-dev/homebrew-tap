class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.2"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.2/sshremote-linux-x86_64"
      sha256 "b363855ced2ad60569b7797af9fb634a96394eb7b295b7a20d03001c0249f55e"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.2/sshremote-linux-aarch64"
      sha256 "7d38811297fa0280ea2ed590d4ed48a7dd4133dd5f83247208322115dbec2d1a"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
