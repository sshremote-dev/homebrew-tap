class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.33"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.33/sshremote-linux-x86_64"
      sha256 "4941006652f66ec220b9257eba733d3e2a324a8aa8918182385817549dd5172a"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.33/sshremote-linux-aarch64"
      sha256 "f8923fb284716737e6c3d74c2cc3adaa2fc8fa66bc7f41fd3c26d6f673fcf68d"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
