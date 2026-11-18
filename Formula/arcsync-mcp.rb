class ArcsyncMcp < Formula
  desc "MCP server giving coding agents ArcSync architecture graphs"
  homepage "https://arcsync.dev/docs/mcp"
  version "0.3.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VanLandinghamLabs/arcsync-mcp/releases/download/v0.3.21/arcsync-mcp-0.3.21-darwin-arm64.tar.gz"
      sha256 "c8a56a523a832c95abf2a6cff13ef6119a9e9436944a4967e3ed7dd440dad276"
    end
    on_intel do
      url "https://registry.npmjs.org/arcsync-mcp/-/arcsync-mcp-0.3.21.tgz"
      sha256 "246f1a68de24d37af89bca087cb309a1867d627e08070ac8b9baf996149bd2e3"
      depends_on "node"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VanLandinghamLabs/arcsync-mcp/releases/download/v0.3.21/arcsync-mcp-0.3.21-linux-arm64.tar.gz"
      sha256 "e7adff3146d9a6f71b4a944a0eac2f79fa76ffe6a6aaf3423d44483e5f405455"
    end
    on_intel do
      url "https://github.com/VanLandinghamLabs/arcsync-mcp/releases/download/v0.3.21/arcsync-mcp-0.3.21-linux-x64.tar.gz"
      sha256 "6e81f8a38efd06d6c9fac1f0c3f628d1ebc4eeac535452e7d8e2e4f82b93a296"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.intel?
      system "npm", "install", *std_npm_args
      bin.install_symlink libexec.glob("bin/*")
    else
      bin.install "arcsync-mcp"
    end
  end

  test do
    request = '{"jsonrpc":"2.0","id":1,"method":"initialize","params":' \
              '{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"brew","version":"0"}}}'
    assert_match '"name":"arcsync"', pipe_output(bin/"arcsync-mcp", "#{request}\n", 0)
  end
end
