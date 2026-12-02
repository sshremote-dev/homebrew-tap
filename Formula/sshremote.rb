class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.13"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.13/sshremote-linux-x86_64"
      sha256 "c0e5381af4ad6d27be242477c509141e116a3c2c8ef83b625becc55345ad1a75"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.13/sshremote-linux-aarch64"
      sha256 "160707b12624b0283b7d96f6e47bb1cade04b3d4f945eef39a3c49c37fe66120"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
