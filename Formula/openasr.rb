# frozen_string_literal: true

# Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry).
class Openasr < Formula
  desc "Local-first, fail-closed speech-to-text CLI (no cloud, no telemetry)"
  homepage "https://github.com/QuintinShaw/openasr"
  version "0.3.1"
  license "Apache-2.0"

  # BEGIN macOS bottle
  if version.to_s == "0.3.1"
    bottle do
      root_url "https://github.com/QuintinShaw/homebrew-tap/releases/download/openasr-v0.3.1"
      sha256 cellar: :any_skip_relocation, arm64_sequoia: "49289b3005dbf2b1d231970012a1a1dad3318fcaaf7aa63e4206b218ba19c83a"
    end
  end
  # END macOS bottle

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-macos-arm64.tar.gz"
      sha256 "f5908ea2db1d82bde2f688b0dac4b7fdfd13dd7c05e2528232828a920899ff09"
    else
      odie "openasr tap currently ships macOS arm64 (Apple Silicon) only; download an x86_64 build from https://github.com/QuintinShaw/openasr/releases"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-arm64.tar.gz"
      sha256 "3986bb4131763788bad15393e387d6ccaab973a1f246cf9fab5def56339d8ea9"
    else
      url "https://github.com/QuintinShaw/openasr/releases/download/v#{version}/openasr-#{version}-linux-x86_64.tar.gz"
      sha256 "ebaeb1fa119fe1b367e5f10b9b075d5e60f9fe83ba06751ea57978a5edfdb726"
    end
  end

  def install
    bin.install "openasr"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openasr --version")
  end
end
