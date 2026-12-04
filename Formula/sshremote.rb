class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.29"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.29/sshremote-linux-x86_64"
      sha256 "e2ff6f504021978a85efe18fe68fba54088bcd3290c53137a211ca0e809c4781"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.29/sshremote-linux-aarch64"
      sha256 "a06faa48f05e450ecd59c8edfaac4f48a4d093e38f6160c274f6697f9979aad0"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
