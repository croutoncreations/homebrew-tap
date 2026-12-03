class AgentLibraryCli < Formula
  desc "Simple remote file management for Agent Library"
  homepage "https://github.com/croutoncreations/agent-library-cli"
  version "0.1.3"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/croutoncreations/agent-library-cli/releases/download/v0.1.3/agent-library-cli_0.1.3_darwin_arm64.tar.gz"
      sha256 "1534f47f370bdcf51a5fa00e652c690e83e048c59fa49b8e11a0f641a19ed92f"
    end
    on_intel do
      url "https://github.com/croutoncreations/agent-library-cli/releases/download/v0.1.3/agent-library-cli_0.1.3_darwin_amd64.tar.gz"
      sha256 "55bddcdbeb1c28bc7a4fdbcdc9298f3c235a24bc3d7df318ca428fd78b7425fa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/croutoncreations/agent-library-cli/releases/download/v0.1.3/agent-library-cli_0.1.3_linux_arm64.tar.gz"
      sha256 "0a7ffcf16ef43c1fef824ee2a99bffba69882d8b29cb99b72a157561113d684b"
    end
    on_intel do
      url "https://github.com/croutoncreations/agent-library-cli/releases/download/v0.1.3/agent-library-cli_0.1.3_linux_amd64.tar.gz"
      sha256 "8b977f20450a353e6cfb8ba9056e14b79cfcb2e9a77ee48dfc0ee982ad80b400"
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
