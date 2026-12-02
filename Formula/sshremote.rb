class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.15"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.15/sshremote-linux-x86_64"
      sha256 "5639a4f77d7c160e1ef1e329a6ec3deefa612fbe37ad3730f1c0b70cc4104ed3"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.15/sshremote-linux-aarch64"
      sha256 "71e773736f680049aa523b60207d551944e2d9f6a6c7ad1aa826bf4d429a58cc"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
