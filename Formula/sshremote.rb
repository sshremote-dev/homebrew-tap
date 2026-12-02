class Sshremote < Formula
  desc "One workspace for all your servers and projects"
  homepage "https://sshremote.dev/"
  version "0.33.10"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.10/sshremote-linux-x86_64"
      sha256 "d9a236e7fff0828cec562d5ad00236a2280e0956a924f18187167d6d40c91de2"
    end
    on_arm do
      url "https://github.com/sshremote-dev/sshremote/releases/download/v0.33.10/sshremote-linux-aarch64"
      sha256 "4842dc619d53862165c0500de5249a7140c9aa4dce0b05786a02a9a4ba8903dd"
    end
  end

  def install
    bin.install Dir["sshremote-linux-*"].first => "sshremote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshremote --version")
  end
end
