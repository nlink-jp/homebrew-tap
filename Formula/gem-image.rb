class GemImage < Formula
  desc "Image generation and editing CLI using Vertex AI Gemini"
  homepage "https://github.com/nlink-jp/gem-image"
  url "https://github.com/nlink-jp/gem-image/releases/download/v0.5.3/gem-image-v0.5.3-darwin-arm64.zip"
  sha256 "e0f72cd5691f212ab0bb2de2bf855bc562333c8709dbc19a9559e8b17313a958"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "gem-image"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/gem-image --version")
  end
end
