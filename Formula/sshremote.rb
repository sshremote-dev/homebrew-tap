class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.26"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.26/sshremote-linux-x86_64"
      sha256 "accebef9e8bd27bb590ad4ef8439d6d8d8c9f89a0c46605ea4319392cf4280fc"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.26/sshremote-linux-aarch64"
      sha256 "64e0126549b627160f7987804ce2fa4ba44bb92717da1cfb718b6fae4826341d"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
