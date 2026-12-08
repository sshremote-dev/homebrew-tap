class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.40"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.40/sshremote-linux-x86_64"
      sha256 "8dba5b48305552a2499905758616da17c5980d778d296ac013cfb065f2c5065f"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.40/sshremote-linux-aarch64"
      sha256 "c7cd89e5375691741a0a55ba0f023dbde690170ad7faa333b602446c9d203875"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
