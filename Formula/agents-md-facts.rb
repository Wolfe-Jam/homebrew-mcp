class AgentsMdFacts < Formula
  desc "Author a minimal AGENTS.md from your repo's facts, never guessed"
  homepage "https://github.com/Wolfe-Jam/agents-md-facts"
  url "https://registry.npmjs.org/agents-md-facts/-/agents-md-facts-0.2.2.tgz"
  sha256 "f43a832b7a52381f897d659a56b0ee18209ebdc7d23f7d517ddf5ebbf6024f45"
  license "MIT"

  depends_on "node@22"

  def install
    system "npm", "install", "--prefix", libexec, "-g", "agents-md-facts@#{version}"
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agents-md-facts --version")
    # A real run, writing nothing: the managed block for a small Node repo.
    (testpath/"package.json").write '{"name":"demo-app","version":"1.0.0","description":"A demo app"}'
    assert_match "# AGENTS.md — demo-app", shell_output("#{bin}/agents-md-facts --stdout")
  end
end
