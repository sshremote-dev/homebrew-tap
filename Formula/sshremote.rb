class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.55"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.55/sshremote-linux-x86_64"
      sha256 "64d104dec303f911b40dca0d000a7c8c42caee56cad8ee9958f9e93cf5c099c0"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.55/sshremote-linux-aarch64"
      sha256 "7002624428bce4c0d496f8ff8ab36dd81700405f09dc6d946a36c6dd084400f3"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
