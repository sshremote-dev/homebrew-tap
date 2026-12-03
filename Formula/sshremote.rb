class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.22"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.22/sshremote-linux-x86_64"
      sha256 "aeae60a08f409744132be09c0ae3b5df9870eb6781aa36caf7d866f66820823b"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.22/sshremote-linux-aarch64"
      sha256 "7324bd10f24e7c33decebe708f3c1bb230d7c7a89afc5685363e2c6e59a5de60"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
