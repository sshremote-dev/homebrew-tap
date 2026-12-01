class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.9"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.9/sshremote-linux-x86_64"
      sha256 "eb67799a2aa94338329821e960becf978cd1f8f91cca3c19931dc99a5908c79d"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.9/sshremote-linux-aarch64"
      sha256 "c6c8a2cec83fd1516e16ef0301fd01186f679bc1b0148361975e3c70172c7090"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
