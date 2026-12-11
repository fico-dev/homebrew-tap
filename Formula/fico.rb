# Written by the release workflow of https://github.com/fico-dev/cli, from
# its packaging/homebrew/fico.rb, and replaced with each stable release.
class Fico < Formula
  desc "Official CLI for the FICO® platform"
  homepage "https://github.com/fico-dev/cli"
  version "0.0.3"
  license "Apache-2.0"

  # There is no build for Intel Macs.
  on_macos do
    on_arm do
      url "https://github.com/fico-dev/cli/releases/download/v0.0.3/fico-0.0.3-darwin-arm64.tar.gz"
      sha256 "89fa7dbe8be49f0a8a3c86680031e9fa9c5dc29e4a23fb36bb318cdc57ba2e2f"
    end
  end

  # The static musl builds, which need no particular glibc.
  on_linux do
    on_intel do
      url "https://github.com/fico-dev/cli/releases/download/v0.0.3/fico-0.0.3-linux-amd64-musl.tar.gz"
      sha256 "2d5173e60e8a451b949329ffcdfcfd931841fc9d03c9d3661ac71874eb336ba1"
    end

    on_arm do
      url "https://github.com/fico-dev/cli/releases/download/v0.0.3/fico-0.0.3-linux-arm64-musl.tar.gz"
      sha256 "343a4b391021bd965653200835f76b7a0181b55c58510db8c4b16dfbe42950bd"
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
