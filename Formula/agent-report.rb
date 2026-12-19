class AgentReport < Formula
  desc "Usage summary of gem-agent, lagent and nagent sessions to attach to a report"
  homepage "https://github.com/nlink-jp/agent-report"
  url "https://github.com/nlink-jp/agent-report/releases/download/v0.7.0/agent-report-v0.7.0-darwin-arm64.zip"
  sha256 "e4661fcd3d10f9c2489992cd03716035b39a55d019165d7fd6348e9b68fd4f68"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "agent-report"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/agent-report --version")
  end
end
