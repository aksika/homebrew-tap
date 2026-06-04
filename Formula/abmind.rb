class Abmind < Formula
  desc "Long-term memory + context engine for AI agents"
  homepage "https://github.com/aksika/abmind"
  url "https://registry.npmjs.org/abmind/-/abmind-0.1.8-alpha.8.tgz"
  sha256 "e7205d38c10c84a3a263eb1abafaf2a26c6194c9c1a6244401bc6b6d2b74381c"
  license "Apache-2.0"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  def post_install
    system bin/"abmind", "install", "--non-interactive"
  end

  def caveats
    <<~EOS
      To set up encryption (recommended):
        abmind passwd

      Memory is ready at ~/.abmind/
    EOS
  end

  test do
    assert_match "abmind", shell_output("#{bin}/abmind --help")
  end
end
