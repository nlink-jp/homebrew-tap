class OpenctiLookup < Formula
  desc "Read-only threat-intelligence lookups against your OpenCTI instance"
  homepage "https://github.com/nlink-jp/opencti-lookup"
  url "https://github.com/nlink-jp/opencti-lookup/releases/download/v0.3.0/opencti-lookup-v0.3.0-darwin-arm64.zip"
  sha256 "c25ea207f953d9bfc14b1b0542887e290e7f0d2f9d262642b807900d26fcd6ee"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "opencti-lookup"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/opencti-lookup --version")
  end
end
