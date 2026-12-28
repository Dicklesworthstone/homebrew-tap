# typed: false
# frozen_string_literal: true

# Release URLs and hashes are verified against bv's sealed release archives.
class Bv < Formula
  desc "Graph-aware task management TUI for beads projects"
  homepage "https://github.com/Dicklesworthstone/beads_viewer"
  version "0.30.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/Dicklesworthstone/beads_viewer/releases/download/v0.30.0/bv_0.30.0_darwin_amd64.tar.gz"
      sha256 "993cb448454eb87a230802aaea80211219867b859c5d26504229e01979820885"

      define_method(:install) do
        bin.install "bv"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/Dicklesworthstone/beads_viewer/releases/download/v0.30.0/bv_0.30.0_darwin_arm64.tar.gz"
      sha256 "e1405d205223dd4f638af1d6589d70894e99c022cad9bb059bfe1b93418af966"

      define_method(:install) do
        bin.install "bv"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/Dicklesworthstone/beads_viewer/releases/download/v0.30.0/bv_0.30.0_linux_amd64.tar.gz"
      sha256 "057bf712c4fa4992fcba0ffba9cdd4b07388d5c572c59e218ab1db6faf1a1b51"
      define_method(:install) do
        bin.install "bv"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Dicklesworthstone/beads_viewer/releases/download/v0.30.0/bv_0.30.0_linux_arm64.tar.gz"
      sha256 "020f9bddcadfdcc38560dfa9209e998aff92fa53d643046a6ed5d3d7270d4237"
      define_method(:install) do
        bin.install "bv"
      end
    end
  end

  def caveats
    <<~EOS
      To get started with bv:
        1. Initialize beads in your project: br init
        2. Launch the TUI: bv

      For AI agent integration, use --robot-* flags:
        bv --robot-triage     # Get prioritized recommendations
        bv --robot-next       # Get single next action
    EOS
  end

  test do
    system "#{bin}/bv", "--version"
  end
end
