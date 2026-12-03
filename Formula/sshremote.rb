class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.18"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.18/sshremote-linux-x86_64"
      sha256 "0f1425f858e9bc5749aad8d5b797ac221abd2b27821e1752495d560ea35795fd"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.18/sshremote-linux-aarch64"
      sha256 "9cff5027ed7f740525231b1d9a39165d52311fcf6e305b25e87afd6f50eb56c6"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
