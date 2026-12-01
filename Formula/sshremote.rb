class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.7"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.7/sshremote-linux-x86_64"
      sha256 "e6358b37a2bbc56a55491594b8e95b37f39c72baf55e5461a0180f0e02ffb4ca"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.7/sshremote-linux-aarch64"
      sha256 "7980c7fa81f80d793a16586dbc122f16d8fb2e8f8ded5476edb8626ea028815c"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
