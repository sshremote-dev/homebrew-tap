class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.28"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.28/sshremote-linux-x86_64"
      sha256 "17308e3717d3dc66a645d6dd4b85ac9d80edb43ec34dad820a10a323cd080e45"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.28/sshremote-linux-aarch64"
      sha256 "48415bde6bf36b1b0427cf6a571e702d1efbdc01fd0c9305192c2ebd0f9000c0"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
