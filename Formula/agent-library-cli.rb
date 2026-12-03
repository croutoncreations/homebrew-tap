class AgentLibraryCli < Formula
  desc "Simple remote file management for Agent Library"
  homepage "https://github.com/croutoncreations/agent-library-cli"
  version "0.1.4"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/croutoncreations/agent-library-cli/releases/download/v0.1.4/agent-library-cli_0.1.4_darwin_arm64.tar.gz"
      sha256 "ec0f25b7716e04435f4cbba408b1756257f0197bde7ff034e3740ed1ec4b47bd"
    end
    on_intel do
      url "https://github.com/croutoncreations/agent-library-cli/releases/download/v0.1.4/agent-library-cli_0.1.4_darwin_amd64.tar.gz"
      sha256 "330d89ba6b3b38e5ade5f8100decd9ae9997e423f2ac0fcc1fbba210aff57564"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/croutoncreations/agent-library-cli/releases/download/v0.1.4/agent-library-cli_0.1.4_linux_arm64.tar.gz"
      sha256 "9c6316b9c3df45670f2f80a3a7f177ad38adee636c1d45cc1581c117e1304169"
    end
    on_intel do
      url "https://github.com/croutoncreations/agent-library-cli/releases/download/v0.1.4/agent-library-cli_0.1.4_linux_amd64.tar.gz"
      sha256 "ce79ce38dc5cbae5de8f2a0f941c793f4b7fa7e1cdeb02bcec94bff464426081"
    end
  end

  def install
    bin.install "al"
    doc.install "THIRD_PARTY_NOTICES.md"
    generate_completions_from_executable(bin/"al", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/al --version")
    assert_match "remote file management", shell_output("#{bin}/al --help")
  end
end
