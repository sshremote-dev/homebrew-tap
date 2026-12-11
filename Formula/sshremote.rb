class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.50"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.50/sshremote-linux-x86_64"
      sha256 "507d47a4802cb2af91e88549bdb32a74a18d426fabf7af5f9bd2892b123b6873"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.50/sshremote-linux-aarch64"
      sha256 "55f062748477885e8250ae695f8abd4c4bb21c6b37b8d230be19864e74eb2a1d"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
