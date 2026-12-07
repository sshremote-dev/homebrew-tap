class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.37"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.37/sshremote-linux-x86_64"
      sha256 "169e8169bc918f9bba03a948e81f4ffc955bd08d7f1702433cc336bb06fa6bc8"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.37/sshremote-linux-aarch64"
      sha256 "03dd4b033e21a583f94abcde7fc1cb6855831a806c7dff8e90ceb50a8e1a448f"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
