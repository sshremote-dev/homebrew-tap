class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.1"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.1/sshremote-linux-x86_64"
      sha256 "8a25df3b69e17b9692e8a20d54e26acb0a5fd7b5ac27ae0652fa8e77be31f0c1"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.1/sshremote-linux-aarch64"
      sha256 "e5a9bb9fd8480ed6953593e7fb650ea181a7d81036916f55fcc625b772d3b6b8"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
