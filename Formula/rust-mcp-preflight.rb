class RustMcpPreflight < Formula
  desc "Check an MCP Registry listing (server.json) before you publish it"
  homepage "https://github.com/Wolfe-Jam/rust-mcp-preflight"
  # The release files carry a "v" in their names (rust-mcp-preflight-v0.2.4-…),
  # so the URLs are built from `version`: the tap's update only changes this line.
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Wolfe-Jam/rust-mcp-preflight/releases/download/v#{version}/rust-mcp-preflight-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "14d7888f9813f49a0add00b530dae09b5b5b96882c58ae22230e73f2791f365e"
    end

    on_intel do
      url "https://github.com/Wolfe-Jam/rust-mcp-preflight/releases/download/v#{version}/rust-mcp-preflight-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "3271552d68bbc4fe7c049c5df622b9b0042e0205b864c0a3cee421b47dd45508"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Wolfe-Jam/rust-mcp-preflight/releases/download/v#{version}/rust-mcp-preflight-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e5da7b5fe6961016b8cb20f1deb5d4a0351fef69b17396457903ea45b8b636c"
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
