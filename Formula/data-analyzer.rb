class DataAnalyzer < Formula
  desc "Large-scale JSON/JSONL analysis CLI using local LLMs"
  homepage "https://github.com/nlink-jp/data-analyzer"
  url "https://github.com/nlink-jp/data-analyzer/releases/download/v0.5.1/data-analyzer-v0.5.1-darwin-arm64.zip"
  sha256 "16205535b64e3667524a542b5a02baf47f25c0f6d4132744e676bf5e9e5e701c"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "data-analyzer"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/data-analyzer --version")
  end
end
