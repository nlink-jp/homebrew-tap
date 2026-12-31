class MermaidToPng < Formula
  desc "Turn a mermaid diagram into a PNG, with no browser"
  homepage "https://github.com/nlink-jp/mermaid-to-png"
  url "https://github.com/nlink-jp/mermaid-to-png/releases/download/v0.1.1/mermaid-to-png-v0.1.1-darwin-arm64.zip"
  sha256 "72c3630d841b609b841195ab8abcea7b2584dc94eedc7d72bf67eb7d64f0a22b"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "mermaid-to-png"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/mermaid-to-png --version")
  end
end
