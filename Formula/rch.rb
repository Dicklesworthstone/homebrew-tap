class Rch < Formula
  desc "Remote Compilation Helper for AI coding agents"
  homepage "https://github.com/Dicklesworthstone/remote_compilation_helper"
  version "2.1.44"
  # Upstream uses the MIT license with an additional OpenAI/Anthropic rider.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "61b77e8325d89f2323468184a6792254025fa03e1cd6aeb6315d004b74626043"
    end
    # No Intel macOS build is published for rch v2.1.44.
  end

  on_linux do
    on_intel do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa9846660a6a1ee552652378280c5317798819f5a68de6f5753ff5c551f5f102"
    end

    on_arm do
      url "https://github.com/Dicklesworthstone/remote_compilation_helper/releases/download/v#{version}/rch-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29deb3e5b436b1d4a0e0358c20f628fbf816113d6367ef392c1d4b19eb06d2f1"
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
