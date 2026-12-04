class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.32"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.32/sshremote-linux-x86_64"
      sha256 "686ba3acccafc7ea2ca73d8cd805e020bd763de6783682fd7b968d8cfa8b3364"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.32/sshremote-linux-aarch64"
      sha256 "326f5da258ebb489ee32c2a98ac8f166e525a77754d679667ddf1401af028820"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
