class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.8"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.8/sshremote-linux-x86_64"
      sha256 "14924d1e70b8a77f9224018f4b0bdad39e88a8cbc2a5517308dabbd0d95fceb7"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.8/sshremote-linux-aarch64"
      sha256 "fc4a16f9afc5f18c5e3b60287e068f49680ca9900d6f7642005a4f60506303e1"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
