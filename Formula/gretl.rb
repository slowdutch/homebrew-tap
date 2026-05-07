class Gretl < Formula
  desc "Control local services by name or port number"
  homepage "https://gretl.dev"
  url "https://registry.npmjs.org/@gretl/cli/-/cli-1.0.4.tgz"
  sha256 "2fd87d8429b8aa58e2d043df850646ccb81761375cc2788adef889349aa4f9c3"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "gretl", shell_output("#{bin}/gr --help 2>&1")
  end
end
