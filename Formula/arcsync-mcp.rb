class ArcsyncMcp < Formula
  desc "MCP server giving coding agents ArcSync architecture graphs"
  homepage "https://arcsync.dev/docs/mcp"
  version "0.3.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VanLandinghamLabs/arcsync-mcp/releases/download/v0.3.24/arcsync-mcp-0.3.24-darwin-arm64.tar.gz"
      sha256 "e87759ddd7a7a92ec759da54ce653d8b6c9c070e8a9deaa4eaec4b20e399fc32"
    end
    on_intel do
      url "https://registry.npmjs.org/arcsync-mcp/-/arcsync-mcp-0.3.24.tgz"
      sha256 "e9b778bb8aceb04e586e36f01bc17cb070edfd7c1144dbf3e85f9e628ac76d6b"
      depends_on "node"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VanLandinghamLabs/arcsync-mcp/releases/download/v0.3.24/arcsync-mcp-0.3.24-linux-arm64.tar.gz"
      sha256 "2099fde7b2e2fc091ef49ed363daf013dcaf2a7743d63f48e13054e71cbf54c9"
    end
    on_intel do
      url "https://github.com/VanLandinghamLabs/arcsync-mcp/releases/download/v0.3.24/arcsync-mcp-0.3.24-linux-x64.tar.gz"
      sha256 "64a888f8e03f467c4fbfbfd694718245a1d3030bdd98c1e244d1ac630d7fe39e"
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
