class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.45"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.45/sshremote-linux-x86_64"
      sha256 "72452e8615e2fc8c2c82c8d4d8946cf4254bdb45e753d61051bdff420ec39051"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.45/sshremote-linux-aarch64"
      sha256 "7e7980b7b2b3ee3345174ea77241d8fc88d2fce8f7fee8a0a9f0a1f800ba4baa"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
