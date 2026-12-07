class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.36"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.36/sshremote-linux-x86_64"
      sha256 "d22ab57f6eb24153bdbdbbc8b78e04c998b47662f6e222b001a5bca641bdc151"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.36/sshremote-linux-aarch64"
      sha256 "903d33aea227d885ff09b7a3fd3c21757f4c032e71efe32282fa1d48b8394291"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
