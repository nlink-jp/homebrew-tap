class IrTimeline < Formula
  desc "Incident-response timeline recorder with browser UI and SQLite"
  homepage "https://github.com/nlink-jp/ir-timeline"
  url "https://github.com/nlink-jp/ir-timeline/releases/download/v0.2.2/ir-timeline-v0.2.2-darwin-arm64.zip"
  sha256 "923aad6e23eeeb917804fe7568ae3b80ae65d9b205ef7f9ed9f9f1d48073c7ec"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ir-timeline"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/ir-timeline --version")
  end
end
