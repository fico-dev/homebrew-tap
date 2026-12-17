# Written by the release workflow of https://github.com/fico-dev/cli, from
# its packaging/homebrew/fico.rb, and replaced with each stable release.
class Fico < Formula
  desc "Official CLI for the FICO® platform"
  homepage "https://github.com/fico-dev/cli"
  version "0.0.4"
  license "Apache-2.0"

  # There is no build for Intel Macs.
  on_macos do
    on_arm do
      url "https://github.com/fico-dev/cli/releases/download/v0.0.4/fico-0.0.4-darwin-arm64.tar.gz"
      sha256 "e494c83336363ee6526159264cd891f41355bda2d44aecfd01d4ebed44a0a33b"
    end
  end

  # The static musl builds, which need no particular glibc.
  on_linux do
    on_intel do
      url "https://github.com/fico-dev/cli/releases/download/v0.0.4/fico-0.0.4-linux-amd64-musl.tar.gz"
      sha256 "c0a6c64fd13dd5c025117c97fc767eab9f412a3f0b55b858d84cc45b597e16e6"
    end

    on_arm do
      url "https://github.com/fico-dev/cli/releases/download/v0.0.4/fico-0.0.4-linux-arm64-musl.tar.gz"
      sha256 "0d2e89581e367244764984414203a4e90dd8773ef91c940cbe5829107f782d67"
    end
  end

  # The completions for bash, zsh and fish, which `fico completion generate
  # <shell>` prints.
  def install
    bin.install "fico"
    generate_completions_from_executable(bin/"fico", "completion", "generate")
  end

  test do
    assert_match "\"version\": \"#{version}\"", shell_output("#{bin}/fico version")
  end
end
