class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.53"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.53/sshremote-linux-x86_64"
      sha256 "38905c90f9e95106c111f06dbc16c5f1e777fce61013836cca488e46e333b420"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.53/sshremote-linux-aarch64"
      sha256 "4a2685d4b16ca8ad8bdca3a4cbd87a9caf8f7c04e9699de169b5a5e4cb413761"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
