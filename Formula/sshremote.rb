class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.43"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.43/sshremote-linux-x86_64"
      sha256 "ac8b3b815302f2cf8622231b0c9243f94d2885e1e4d2e68718313ba6c62aebbc"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.43/sshremote-linux-aarch64"
      sha256 "ef6a7e67b6c7d1e9db01c9990106dce814becd8160b8fb969549d87f654f779e"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
