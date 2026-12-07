class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.38"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.38/sshremote-linux-x86_64"
      sha256 "0294df6800dfeacc826125b49017e13313980d203142a7a9ccc4b0420a6f9f57"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.38/sshremote-linux-aarch64"
      sha256 "5b5637a578a5a70c77f176f95b8fca18975b19092599922afb028caee4b26543"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
