class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.25"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.25/sshremote-linux-x86_64"
      sha256 "e094d2450efe00e2d709101201caa5c1960962c8a726390ece2670a02a0851f9"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.25/sshremote-linux-aarch64"
      sha256 "39d04fe6a3b5b9496d3e0585cc1f73a4ce25c7e8c81e076fa7e251e0f3af7d4f"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
