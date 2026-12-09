class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.47"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.47/sshremote-linux-x86_64"
      sha256 "e05791a06d426bf26d63ef5bce7356afae5814a2410e1350b094cd8db1d1546d"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.47/sshremote-linux-aarch64"
      sha256 "f90a664a17f9fd9b577989b2b299b1a1cc97a522d1e9cac3253aa7bee248c861"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
