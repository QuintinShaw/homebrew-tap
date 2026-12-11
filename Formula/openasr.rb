# frozen_string_literal: true

# Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry).
class Openasr < Formula
  desc "Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry)"
  homepage "https://github.com/QuintinShaw/openasr"
  version "0.2.1"
  license "Apache-2.0"

  # BEGIN macOS bottle
  if version.to_s == "0.2.1"
    bottle do
      root_url "https://github.com/QuintinShaw/homebrew-tap/releases/download/openasr-v0.2.1"
      sha256 cellar: :any_skip_relocation, arm64_sequoia: "3976f4d43fa9ac11728c8a0dbc3d381ec2f46d9a0a5ed24f5bf2998e16873ff9"
    end
  end
  # END macOS bottle

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-macos-arm64.tar.gz"
      sha256 "ac961999720ab1314ee8e596e3e09c744120d0665bd4a4f790435d9a432ecac4"
    else
      odie "openasr tap currently ships macOS arm64 (Apple Silicon) only; download an x86_64 build from https://github.com/QuintinShaw/openasr/releases"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-arm64.tar.gz"
      sha256 "af03750aa65d0fb312e9330bb38107bc73b8c32b9291d60ab217de7f3d9bff1f"
    else
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-x86_64.tar.gz"
      sha256 "120b293a16885612f0964931a7e45a26a8df343dd82025592ca740bb86e0bbdd"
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
