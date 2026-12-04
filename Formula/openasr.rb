# frozen_string_literal: true

# Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry).
class Openasr < Formula
  desc "Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry)"
  homepage "https://github.com/QuintinShaw/openasr"
  version "0.2.0"
  license "Apache-2.0"

  # BEGIN macOS bottle
  if version.to_s == "0.2.0"
    bottle do
      root_url "https://github.com/QuintinShaw/homebrew-tap/releases/download/openasr-v0.2.0"
      sha256 cellar: :any_skip_relocation, arm64_sequoia: "6d368c96b0cf5a0893c8de48c06cd80874e6570dff8855f7532a7ea6187df9b9"
    end
  end
  # END macOS bottle

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-macos-arm64.tar.gz"
      sha256 "098507bc8d33fc64b1bc9effc9d801c0dd16e865993a593dabadf315926c0e1f"
    else
      odie "openasr tap currently ships macOS arm64 (Apple Silicon) only; download an x86_64 build from https://github.com/QuintinShaw/openasr/releases"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-arm64.tar.gz"
      sha256 "2fd23158a7240f488d85c58a32f29dc500cdeafa6fc565af27dfd20a178b9ed0"
    else
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-x86_64.tar.gz"
      sha256 "e61b6174f760a9df38e7ca4ebe9e06ae91108a4618fd57fc511617e85771604f"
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
