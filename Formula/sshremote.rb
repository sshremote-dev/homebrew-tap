class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.11"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.11/sshremote-linux-x86_64"
      sha256 "f8b90915efa2c92ead5d979ee8dd32d400b4d3c37586892c4bc397bc40788047"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.11/sshremote-linux-aarch64"
      sha256 "a2636b7c70bdf67642a0538f63f634c566d920ab49f73981dcc8efbeac13190a"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
