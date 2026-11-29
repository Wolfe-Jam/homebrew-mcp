class McpServerCardCheck < Formula
  desc "Check an MCP Server Card (SEP-2127) and AI Catalog, rule by rule"
  homepage "https://github.com/Wolfe-Jam/mcp-server-card-check"
  url "https://registry.npmjs.org/mcp-server-card-check/-/mcp-server-card-check-0.7.3.tgz"
  sha256 "f36566c739b05637aabf6c19ba18736ed612cf661bf05678684d4deeae52f632"
  license "MIT"

  depends_on "node@22"

  def install
    system "npm", "install", "--prefix", libexec, "-g", "mcp-server-card-check@#{version}"
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/server-card-check --version")
    assert_match version.to_s, shell_output("#{bin}/mcp-server-card-check --version")
  end
end
