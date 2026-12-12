class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.51"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.51/sshremote-linux-x86_64"
      sha256 "99194ba49b13f73c036c3d9197c201856c21e2a6cbf553e78d8134ae87459737"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.51/sshremote-linux-aarch64"
      sha256 "8b2141f18f405f9025cda04bce41e07e63f8344a5fed70cef142fc4388a6b283"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
