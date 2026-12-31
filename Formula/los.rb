class Los < Formula
  desc "Autonomous workers that do their jobs day and night by rules you set"
  homepage "https://github.com/nlink-jp/los"
  url "https://github.com/nlink-jp/los/releases/download/v0.1.2/los-v0.1.2-darwin-arm64.zip"
  sha256 "422858a127e1d03b498f62c988ec71842bb86fa2efeb4cd660653213e2cc2df9"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "los"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/los --version")
  end
end
