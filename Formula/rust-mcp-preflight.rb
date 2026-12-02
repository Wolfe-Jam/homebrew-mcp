class RustMcpPreflight < Formula
  desc "Check an MCP Registry listing (server.json) before you publish it"
  homepage "https://github.com/Wolfe-Jam/rust-mcp-preflight"
  # The release files carry a "v" in their names (rust-mcp-preflight-v0.2.4-…),
  # so the URLs are built from `version`: the tap's update only changes this line.
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Wolfe-Jam/rust-mcp-preflight/releases/download/v#{version}/rust-mcp-preflight-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "51c7c2d187403c388e119a536fcb8edaad480665bad7acdf5c190e3a8fc62ac4"
    end

    on_intel do
      url "https://github.com/Wolfe-Jam/rust-mcp-preflight/releases/download/v#{version}/rust-mcp-preflight-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "7bc53867f114dd639b6bde8b00bf48f12ddc0f180ac7bf1518b4fa151ea79bcc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Wolfe-Jam/rust-mcp-preflight/releases/download/v#{version}/rust-mcp-preflight-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0bd2672e72babadaa663d99b084ca426805a2e3d41ae04425b1de2f49ce9de4"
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
