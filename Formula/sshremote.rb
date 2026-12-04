class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.30"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.30/sshremote-linux-x86_64"
      sha256 "4546a9a78e03c927c771d3c19b514d8630e0399a05795eecbe3db80ab339777a"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.30/sshremote-linux-aarch64"
      sha256 "6ed6b6a3eb212469c6deaacec4ef05735b4e948484f623ad5f9759392f58fa9c"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
