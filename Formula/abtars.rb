class Abtars < Formula
  desc "AI bridge — connect LLMs to Telegram, Discord, and more"
  homepage "https://github.com/aksika/abtars"
  url "https://registry.npmjs.org/abtars/-/abtars-0.4.2.tgz"
  sha256 "15160e4ef90e54e53eeb1c6c4cc76b8b03073adf16408e0fdfa831d078516b79"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  def post_install
    system bin/"abtars", "install", "--mode=simple"
  end

  def caveats
    <<~EOS
      To complete setup:
        abtars onboard

      To add persistent memory:
        brew install aksika/tap/abmind
        abmind install
        abtars restart
    EOS
  end

  test do
    assert_match "abtars", shell_output("#{bin}/abtars --help")
  end
end
