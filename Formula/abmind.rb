class Abmind < Formula
  desc "Long-term memory + context engine for AI agents"
  homepage "https://github.com/aksika/abmind"
  url "https://registry.npmjs.org/abmind/-/abmind-0.1.1.tgz"
  sha256 "87176d51472f4384384df05783527692c29c7f2d"
  license "MIT"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.1.1", shell_output("#{bin}/abmind --version 2>&1")
  end
end
