class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.5"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.5/sshremote-linux-x86_64"
      sha256 "abf403a6b52f06a11c25af952e0ed8cb60522fed720c8411289bd22666b4fd8a"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.5/sshremote-linux-aarch64"
      sha256 "e7b1704de0e55ea0b1dec3c1e2fc74cf3feaba1e5cf77e9907d4b8ac8ca0c373"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
