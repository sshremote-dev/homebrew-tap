class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.52"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.52/sshremote-linux-x86_64"
      sha256 "1cd72f8c5aa1dd4ddc3bda6f8150d8850393e9a11bdd5c8f635feca1e282db10"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.52/sshremote-linux-aarch64"
      sha256 "c87c0dc5b08a76b06e465e26d9805897b7c4eacb87341eaf79e67464d62c68c2"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
