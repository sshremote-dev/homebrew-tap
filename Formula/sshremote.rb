class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.31"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.31/sshremote-linux-x86_64"
      sha256 "b65fa699bec562ee374585e587a6f5db08663a1a553b45d58af182fa5cb6c912"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.31/sshremote-linux-aarch64"
      sha256 "b31d19365bcf30286ac649726293cce25e9e3c644db36c3a7c3fa49e4a8a790d"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
