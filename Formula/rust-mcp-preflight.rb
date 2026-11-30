class RustMcpPreflight < Formula
  desc "Check an MCP Registry listing (server.json) before you publish it"
  homepage "https://github.com/Wolfe-Jam/rust-mcp-preflight"
  # The release files carry a "v" in their names (rust-mcp-preflight-v0.2.4-…),
  # so the URLs are built from `version`: the tap's update only changes this line.
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Wolfe-Jam/rust-mcp-preflight/releases/download/v#{version}/rust-mcp-preflight-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "a66e984217ce8c2cca9ae7f670d01df26c0e0552221e3b098c57adc255965446"
    end

    on_intel do
      url "https://github.com/Wolfe-Jam/rust-mcp-preflight/releases/download/v#{version}/rust-mcp-preflight-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "271316e717e454bef5706c81b54151ff817ec73b79b52fa3658acb2091dcb1b8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Wolfe-Jam/rust-mcp-preflight/releases/download/v#{version}/rust-mcp-preflight-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3350c6d37b7d7618126d128a83eeba955aae0bfa8df9bb3439a2965e78c9bcd9"
    end
  end

  def install
    bin.install "rust-mcp-preflight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-mcp-preflight --version")
    # A real check run: a server.json that can't be read exits 2 and says why.
    output = shell_output("#{bin}/rust-mcp-preflight #{testpath}/missing.json 2>&1", 2)
    assert_match "can't read", output
  end
end
