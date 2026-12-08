class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.42"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.42/sshremote-linux-x86_64"
      sha256 "03c610816f527acd536f844f759d3ffeea65f6cd5a38f3fe3463a6944d6ac29f"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.42/sshremote-linux-aarch64"
      sha256 "c3ecaf78e321f1293c1d5dd451254d13274dbab205ee8f3d1f0a475c83326dd3"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
