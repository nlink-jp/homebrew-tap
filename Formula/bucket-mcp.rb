class BucketMcp < Formula
  desc "Read-only MCP server for Amazon S3 and Google Cloud Storage"
  homepage "https://github.com/nlink-jp/bucket-mcp"
  url "https://github.com/nlink-jp/bucket-mcp/releases/download/v0.1.0/bucket-mcp-v0.1.0-darwin-arm64.zip"
  sha256 "61fdb7d3a8e9ca9814b5a6039a9e41b4a7fec260b5985d677f989076f4110ba1"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bucket-mcp"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/bucket-mcp --version")
  end
end
