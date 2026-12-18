# Written by the release workflow of https://github.com/fico-dev/cli, from
# its packaging/homebrew/fico.rb, and replaced with each stable release.
class Fico < Formula
  desc "Official CLI for the FICO® platform"
  homepage "https://github.com/fico-dev/cli"
  version "0.0.5"
  license "Apache-2.0"

  # There is no build for Intel Macs.
  on_macos do
    on_arm do
      url "https://github.com/fico-dev/cli/releases/download/v0.0.5/fico-0.0.5-darwin-arm64.tar.gz"
      sha256 "274190274b45c99ae3c98e324853d469231fd8d7146fad48fc07cdab2bbad071"
    end
  end

  # The static musl builds, which need no particular glibc.
  on_linux do
    on_intel do
      url "https://github.com/fico-dev/cli/releases/download/v0.0.5/fico-0.0.5-linux-amd64-musl.tar.gz"
      sha256 "06197b4aff33085495cb953f2a706cb8db9fde695ff5dd3af4fa6ef33e08b6e8"
    end

    on_arm do
      url "https://github.com/fico-dev/cli/releases/download/v0.0.5/fico-0.0.5-linux-arm64-musl.tar.gz"
      sha256 "1dbc1b84bea2d64092f8b49e4dbda5272dadd104171e8f2d9c43ab46657e5cd7"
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
