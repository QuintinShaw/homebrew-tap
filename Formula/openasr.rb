# frozen_string_literal: true

# Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry).
class Openasr < Formula
  desc "Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry)"
  homepage "https://github.com/QuintinShaw/openasr"
  version "0.2.9"
  license "Apache-2.0"

  # BEGIN macOS bottle
  if version.to_s == "0.2.9"
    bottle do
      root_url "https://github.com/QuintinShaw/homebrew-tap/releases/download/openasr-v0.2.9"
      sha256 cellar: :any_skip_relocation, arm64_sequoia: "1d60befdd8c01c2bacda69d5fef11f4733a7f59e31ab89a5e62756aaef93dc34"
    end
  end
  # END macOS bottle

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-macos-arm64.tar.gz"
      sha256 "73af67bfe610f5e763abdd0bd4c99214a35ee111ed36c4f1c88196c183023778"
    else
      odie "openasr tap currently ships macOS arm64 (Apple Silicon) only; download an x86_64 build from https://github.com/QuintinShaw/openasr/releases"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-arm64.tar.gz"
      sha256 "83c9eac81f5cde4c0e69a942f4b8bf24117e668609ff3b8852de3b13e89aecba"
    else
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-x86_64.tar.gz"
      sha256 "4782cfef2d2f4f279eeeeed90ca792474f65077946ef00cb5140815421a77718"
    end
  end

  def install
    bin.install "openasr"
    doc.install "README.md"
    doc.install "docs/FAQ.md" => "FAQ.md"
    doc.install "docs/KNOWN_LIMITATIONS.md" => "KNOWN_LIMITATIONS.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openasr --version")
  end
end
