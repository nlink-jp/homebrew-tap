class Nagent < Formula
  desc "Agent runtime for Vertex AI Gemini and local LLMs"
  homepage "https://github.com/nlink-jp/nagent"
  url "https://github.com/nlink-jp/nagent/releases/download/v0.13.0/nagent-v0.13.0-darwin-arm64.zip"
  sha256 "2054c860765fb94a73998ddd00d731768a5e77e23ef126c52a80840ac48713e2"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "nagent"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/nagent --version")
  end
end
