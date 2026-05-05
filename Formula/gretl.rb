class Gretl < Formula
  desc "Control local services by name or port number"
  homepage "https://gretl.dev"
  url "https://registry.npmjs.org/@gretl/cli/-/cli-1.0.2.tgz"
  sha256 "72e6667b8552a32e549a614808c7b5708929332642b779c9023ff9fd1a48138b"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "gretl", shell_output("#{bin}/gretl --version 2>&1", 1)
  end
end
