class Rch < Formula
  desc "Remote Compilation Helper for AI coding agents"
  homepage "https://github.com/Dicklesworthstone/remote_compilation_helper"
  version "2.1.46"
  # Upstream uses the MIT license with an additional OpenAI/Anthropic rider.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "eeaf7a0b1c14870c965d29e54182125b578f9584d5f79fe0a5d23c9cbf940f90"
    end
    # No Intel macOS build is published for rch v2.1.46.
  end

  on_linux do
    on_intel do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c52f198e14d9fbb26a9c70a572e6a35ac4dcb3ffb77dbca3165846e31b07994d"
    end

    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f44903face13dc3eecf62608367b5bf42769a6c67e8840981b413fac1d9cbfea"
    end
  end

  def install
    bin.install "rch"
    # Lightweight PreToolUse hook frontend; hook setup prefers it when it sits beside rch.
    bin.install "rch-hook"
    bin.install "rchd"
    bin.install "rch-wkr"
  end

  def caveats
    <<~EOS
      RCH offloads compilation commands to remote workers for AI coding agents.

      Quick start:
        rch init
        rch doctor
        rch workers probe --all
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rch --version")
    assert_match version.to_s, shell_output("#{bin}/rch-hook --version")
    assert_match "doctor", shell_output("#{bin}/rch --help")
  end
end
