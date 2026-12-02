class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.12"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.12/sshremote-linux-x86_64"
      sha256 "2c6e158f589f655938ca183f2b84e1cb0f0d42f5860429e8140f45984e9493c0"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.12/sshremote-linux-aarch64"
      sha256 "c6e319dd6dbcf5faf68e01d03b01f4353466d6b0d083f7ec1e03d2b627f7042f"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
