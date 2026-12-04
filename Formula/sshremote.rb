class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.27"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.27/sshremote-linux-x86_64"
      sha256 "49a135dec7093b252d368482885b3b1667ee21f8de1e593c3c9f13bdcc4b479a"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.27/sshremote-linux-aarch64"
      sha256 "8f988fbf5a93b25c6fe73ebdd10b32e8890713d3bcf080a5f1844996d6dced7f"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
