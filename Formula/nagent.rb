class Nagent < Formula
  desc "Agent runtime for Vertex AI Gemini and local LLMs"
  homepage "https://github.com/nlink-jp/nagent"
  url "https://github.com/nlink-jp/nagent/releases/download/v0.20.1/nagent-v0.20.1-darwin-arm64.zip"
  sha256 "c7b52917e63890590f7c1e9f79278cb9a2720cced850680aceb23875ed481b1b"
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
