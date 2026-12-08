class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.41"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.41/sshremote-linux-x86_64"
      sha256 "3b4732f10466938d07ab79da4ba94cefec35f097055bff1d36dcb9245d718c1e"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.41/sshremote-linux-aarch64"
      sha256 "556edc641a6ec8fbdc82b17dd817975056d31fbf13af62e6464122b3484283c8"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
