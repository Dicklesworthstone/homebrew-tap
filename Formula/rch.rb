class Rch < Formula
  desc "Remote Compilation Helper for AI coding agents"
  homepage "https://github.com/Dicklesworthstone/remote_compilation_helper"
  version "2.1.45"
  # Upstream uses the MIT license with an additional OpenAI/Anthropic rider.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "70ed5f194f56cc47c87572c7ba89fd38c7e5e96be74dcfa030922cdad5d62759"
    end
    # No Intel macOS build is published for rch v2.1.45.
  end

  on_linux do
    on_intel do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e46d8a6e776ba5505bb7890c1c0ec93ba99856aaca11a30c55a06b0c72b61d31"
    end

    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27d608a28869ec9a049747d860b15f8ed78c5ab828a6c54b44c614837a6545d0"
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
