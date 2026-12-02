class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.16"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.16/sshremote-linux-x86_64"
      sha256 "aa830a58e6c07b0963c2610c294c151390b10a0baaf764c6d01e0e5c19a5a02b"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.16/sshremote-linux-aarch64"
      sha256 "c980cc9280fd3034c4e51cd5c5886ff88298326b18791e21ceefcb2e1c9792da"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
