class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.54"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.54/sshremote-linux-x86_64"
      sha256 "3f8106b6783f195385a5bc68ea9ce6a215831c4cb7f304fc010323049d1ce4b9"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.54/sshremote-linux-aarch64"
      sha256 "1a22649ada5986989973191592476b2136ea492329d5a045b9695a87fc5b6583"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
