# typed: false
# frozen_string_literal: true

# ee (Eidetic Engine CLI) - local-first memory substrate for coding agents
class Ee < Formula
  desc "Durable, local-first, explainable memory for coding agents"
  homepage "https://github.com/Dicklesworthstone/eidetic_engine_cli"
  version "0.20.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Dicklesworthstone/eidetic_engine_cli/releases/download/v0.20.0/ee-aarch64-apple-darwin.tar.xz"
      sha256 "fe2c6814f54e4fd442ceac77c2b599485389840d4f837ec7bfe1826e35a0842c"
    end

    on_intel do
      url "https://github.com/Dicklesworthstone/eidetic_engine_cli/releases/download/v0.20.0/ee-x86_64-apple-darwin.tar.xz"
      sha256 "05e9a45f8f9613a2c9ae4dc7a8560a5a17226287c7c1fcc1ffdee5424b706672"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Dicklesworthstone/eidetic_engine_cli/releases/download/v0.20.0/ee-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "642b80019e849a3e1ffa4230ea5c78dee0128be2ef43ed7f003b3f33166e4dcc"
    end

    on_intel do
      url "https://github.com/Dicklesworthstone/eidetic_engine_cli/releases/download/v0.20.0/ee-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b2af43f1e225a02ca0e7480c9092ca3f1499d2f9a8346c2f11314e5138e62f55"
    end
  end

  def install
    bin.install "ee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ee --version")
  end
end
