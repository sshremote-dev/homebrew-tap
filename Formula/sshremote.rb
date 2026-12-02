class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.14"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.14/sshremote-linux-x86_64"
      sha256 "c20bc47bc29efdda634a1fa4c9f485ad8c6918ffe52acd356398f8b0200ca04f"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.14/sshremote-linux-aarch64"
      sha256 "61cdc3c7150e377a6ff205d60674160d3ccc6c15a71d0203cdf517baa38148b1"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
