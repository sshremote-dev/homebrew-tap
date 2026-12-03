class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.24"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.24/sshremote-linux-x86_64"
      sha256 "f56c0977791b723fb4f3f00dd3ed9fdd8662f31f4d9f5b06cebd457018c95f58"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.24/sshremote-linux-aarch64"
      sha256 "ec3c7aa3d599a0e5de1cb93117eb27b6ceec57351c3736a367f48ea76e75df65"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
