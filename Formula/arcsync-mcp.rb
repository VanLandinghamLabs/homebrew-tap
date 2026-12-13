class ArcsyncMcp < Formula
  desc "MCP server giving coding agents ArcSync architecture graphs"
  homepage "https://arcsync.dev/docs/mcp"
  version "0.3.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VanLandinghamLabs/arcsync-mcp/releases/download/v0.3.22/arcsync-mcp-0.3.22-darwin-arm64.tar.gz"
      sha256 "aeca44cd474f7af15d9ed3c1ec80b1258716f4844b6129c0f1350dd46f7abe9a"
    end
    on_intel do
      url "https://registry.npmjs.org/arcsync-mcp/-/arcsync-mcp-0.3.22.tgz"
      sha256 "9d7845b199980ebab688c93256d5299919cf0ef3696aefa13afc6c50f4e79748"
      depends_on "node"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VanLandinghamLabs/arcsync-mcp/releases/download/v0.3.22/arcsync-mcp-0.3.22-linux-arm64.tar.gz"
      sha256 "cdb2a91930ab0e06fce09ed4470d4c9d2d0d05858206911c7f0587ac6ebd498f"
    end
    on_intel do
      url "https://github.com/VanLandinghamLabs/arcsync-mcp/releases/download/v0.3.22/arcsync-mcp-0.3.22-linux-x64.tar.gz"
      sha256 "444286ed8ce6347dcfcfc7be78b72f3c9ce54dab9946dac6beb3498915b4a6dd"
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
