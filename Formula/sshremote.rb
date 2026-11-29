class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.0"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.0/sshremote-linux-x86_64"
      sha256 "4c5d4dd306a7ec07d0e0c2f256d80f876faae0cf750a09cdbe8b0add08fd3ca7"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.0/sshremote-linux-aarch64"
      sha256 "45216151a726f70c6b832b67254112964a6f8fb1526a56e3270768baf072619e"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
