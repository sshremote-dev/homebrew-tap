class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.46"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.46/sshremote-linux-x86_64"
      sha256 "d9def8f32143dfa21e865755c1c49648d4056114c2981c140d5acfa16f1819b4"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.46/sshremote-linux-aarch64"
      sha256 "02a1c49e98e43cbc97c867876a412a752f6e5f82252e5ac3569dec559b4eff3a"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
