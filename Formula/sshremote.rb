class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.39"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.39/sshremote-linux-x86_64"
      sha256 "fbde2feb848a7c4404ac7780dff034e5ba066dbce1a21f4c0d5c3a989118cc4b"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.39/sshremote-linux-aarch64"
      sha256 "129e8566a1a29b594d18165f12003f69f7ddfce7b031cfba186e3b6d2c197655"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
