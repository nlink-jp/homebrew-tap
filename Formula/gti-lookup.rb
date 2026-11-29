class GtiLookup < Formula
  desc "Curated threat-actor context for an indicator, from Google Threat Intelligence"
  homepage "https://github.com/nlink-jp/gti-lookup"
  url "https://github.com/nlink-jp/gti-lookup/releases/download/v0.3.0/gti-lookup-v0.3.0-darwin-arm64.zip"
  sha256 "7aea1a37ed56d2b6b0f3f093254492671651f0c055df1b7af94e16e6edcc4015"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "gti-lookup"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/gti-lookup --version")
  end
end
