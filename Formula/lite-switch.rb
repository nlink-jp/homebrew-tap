class LiteSwitch < Formula
  desc "Natural-language classifier for shell pipelines"
  homepage "https://github.com/nlink-jp/lite-switch"
  url "https://github.com/nlink-jp/lite-switch/releases/download/v0.3.1/lite-switch-v0.3.1-darwin-arm64.zip"
  sha256 "3466ef19d852a78c79c4d5deb824bdb6533fe59687470852bc434939f51fab8c"
  license "MIT"

  # Prebuilt, Developer ID signed + Apple-notarized Apple Silicon binary.
  # Building from source would strip the signature, so the tap installs the
  # notarized release asset as-is (arm64 only; darwin is Apple Silicon only).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "lite-switch"
  end

  # The tool MUST answer `--version`, not only a `version` subcommand: without
  # the flag it exits non-zero, `shell_output` raises, and `brew test` fails —
  # while `brew install` still succeeds, so the breakage only surfaces once the
  # tool is in the tap. With cobra, `rootCmd.Version = Version` provides the
  # flag; keep its output identical to the subcommand's and pin both in a test.
  test do
    assert_match version.to_s, shell_output("#{bin}/lite-switch --version")
  end
end
