class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.23"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.23/sshremote-linux-x86_64"
      sha256 "5c99c76efb3b2e60fd11b1fa08097eea198ef9198dc15bc24b818ceb3f12d8aa"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.23/sshremote-linux-aarch64"
      sha256 "9db62de447b2d263df43055ef4efd2107451c2a8c71acbd2ab4bee79fc919cb6"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
