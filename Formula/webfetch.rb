# Homebrew formula for webfetch.
#
# Published to the tap repo github.com/ashlrai/homebrew-webfetch.
class Webfetch < Formula
  desc "License-first federated image search for AI agents and humans"
  homepage "https://getwebfetch.com"
  url "https://registry.npmjs.org/getwebfetch/-/getwebfetch-0.1.3.tgz"
  version "0.1.3"
  sha256 "22f0f8dd70787fca72c73931585d7add435c1c093a67daf9727b3ee230f2785c"
  license "MIT"

  depends_on "node"

  def install
    # Unpack the npm tarball into libexec and resolve runtime deps with npm.
    libexec.install Dir["*"]
    cd libexec/"package" do
      system "npm", "install", *std_npm_args(prefix: false), "--omit=dev"
    end

    # Launcher shim on PATH.
    (bin/"webfetch").write <<~SHIM
      #!/usr/bin/env bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/package/dist/index.js" "$@"
    SHIM
    (bin/"webfetch").chmod 0755
  end

  test do
    assert_match "webfetch", shell_output("#{bin}/webfetch --help")
  end
end
