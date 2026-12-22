class Rch < Formula
  desc "Remote Compilation Helper for AI coding agents"
  homepage "https://github.com/Dicklesworthstone/remote_compilation_helper"
  version "2.1.47"
  # Upstream uses the MIT license with an additional OpenAI/Anthropic rider.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "4f91467c886abba559ad07d06e443418caf7645d83985c319e102bbe6e21f346"
    end
    # No Intel macOS build is published for rch v2.1.47.
  end

  on_linux do
    on_intel do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d3e6ceeada61e644c5c9b34b8f7882fa30975f5d3148233db0fdfa469de169b"
    end

    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03fca281dacc27a6b50530f16308bf70ff3f1b7b80aadfef6c6fd2f818e23d13"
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
