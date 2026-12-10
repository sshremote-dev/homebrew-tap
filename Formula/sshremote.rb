class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.49"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.49/sshremote-linux-x86_64"
      sha256 "5e3bf6aa8d37a95dba09d18e15cf1010805027014d7878dceed0caedfd692cf7"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.49/sshremote-linux-aarch64"
      sha256 "b06294887a719a670b5ee8c8627ecce0141861b34a654a868f2c2d869f17d63b"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
