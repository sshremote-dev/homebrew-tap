class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.3"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.3/sshremote-linux-x86_64"
      sha256 "d08af05db54664d5df59828fd6b93210b79ff5f936dae6b27f3086617a676e4d"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.3/sshremote-linux-aarch64"
      sha256 "ea4094468f139fb5edec190e5708cdb92a7b1b27bb724f788be7357094233c61"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
