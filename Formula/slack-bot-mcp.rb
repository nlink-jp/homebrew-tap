class SlackBotMcp < Formula
  desc "Slack for an AI agent as its own bot: MCP tools and a watch for replies"
  homepage "https://github.com/nlink-jp/slack-bot-mcp"
  url "https://github.com/nlink-jp/slack-bot-mcp/releases/download/v0.2.0/slack-bot-mcp-v0.2.0-darwin-arm64.zip"
  sha256 "d0f7d201cfe61907512905c43c3d242e5244549fea52ddf644ed62493ec2e055"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "slack-bot-mcp"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/slack-bot-mcp --version")
  end
end
