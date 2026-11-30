class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.4"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.4/sshremote-linux-x86_64"
      sha256 "c6ed8e921e7c35f8862a35ececedee99f2731d60d0805ed0ab528a8f160d8f86"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.4/sshremote-linux-aarch64"
      sha256 "e7bc4f57b017757dab69bae2035d7b4cfba6e56f2d3f1cecfe1970b2935bf607"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
