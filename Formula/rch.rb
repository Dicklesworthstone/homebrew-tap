class Rch < Formula
  desc "Remote Compilation Helper for AI coding agents"
  homepage "https://github.com/Dicklesworthstone/remote_compilation_helper"
  version "2.1.48"
  # Upstream uses the MIT license with an additional OpenAI/Anthropic rider.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "37b95dc373bad6f34ab21f2186e4f7ef040c10a14fb74b60039ef5ff075a7d39"
    end
    # No Intel macOS build is published for rch v2.1.48.
  end

  on_linux do
    on_intel do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2368e7c3dcdc2b7284ce70bcb19707e2f66c01fa3038a30e8548a8af691b998b"
    end

    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b590ea4af4d2b4fe611ddacdcdb930f05cdcb91023f3642524f0274ead96eddd"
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
