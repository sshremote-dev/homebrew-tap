class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.44"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.44/sshremote-linux-x86_64"
      sha256 "16f726ddcf5428570fb95deb438dc9812ec80de83eb6a871cce7e31bbaa5ee79"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.44/sshremote-linux-aarch64"
      sha256 "ece03a21d2a5af368a46892e31fba57b8eb0bc8c6ae53c8df9b8f8ab7843bb7a"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
