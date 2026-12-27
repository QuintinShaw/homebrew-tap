# frozen_string_literal: true

# Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry).
class Openasr < Formula
  desc "Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry)"
  homepage "https://github.com/QuintinShaw/openasr"
  version "0.2.10"
  license "Apache-2.0"

  # BEGIN macOS bottle
  if version.to_s == "0.2.10"
    bottle do
      root_url "https://github.com/QuintinShaw/homebrew-tap/releases/download/openasr-v0.2.10"
      sha256 cellar: :any_skip_relocation, arm64_sequoia: "7ed9996fe5dd263c181be4f01ca9e6f813016e649a8a1c43ba9075419f67d818"
    end
  end
  # END macOS bottle

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-macos-arm64.tar.gz"
      sha256 "719f1e84aa0cd2d2129797a58081b5eb50b7051b3f50898a151c8e27c9bbc528"
    else
      odie "openasr tap currently ships macOS arm64 (Apple Silicon) only; download an x86_64 build from https://github.com/QuintinShaw/openasr/releases"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-arm64.tar.gz"
      sha256 "6c0533f1fb0cd646b84ffdc9c24b628eb8d77ea3dc33c257eb7414c7cf9bcec1"
    else
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-x86_64.tar.gz"
      sha256 "e78d3565a98021c20407c42d08b11ce083556b682a0e24f5621c792df9619908"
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
