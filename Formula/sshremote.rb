class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.6"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.6/sshremote-linux-x86_64"
      sha256 "9d6e87e28779ec55503a9270f483d578ef7f7122e0eecc7b1cdceca344ec557c"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.6/sshremote-linux-aarch64"
      sha256 "014e6657abb3abf8897f8169ea15882bb1591ddf7937cd484e391d12858cb18e"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
