class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.20"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.20/sshremote-linux-x86_64"
      sha256 "96c62721b849bb6a4bf238785611115a91029c8678d0589f0aa3d614831e1f76"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.20/sshremote-linux-aarch64"
      sha256 "b49580597ab06d7260a7ef73911669c6b2d5bcf4332ac4df9c0a89a364520bcf"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
