# typed: false
# frozen_string_literal: true

# Generated from the immutable DataCode Runtime manifest. Do not edit manually.
class Datacode < Formula
  desc "AI coding agent for the terminal"
  homepage "https://github.com/sagiller/datacode-releases"
  license "MIT"
  version "1.4.0"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagiller/datacode-releases/releases/download/v1.4.0/datacode-darwin-arm64.zip"
      sha256 "e1ad0486c09f0d2710d3fb2f1cedd08fd4208259b6cf228147ad1801da1241bd"
    else
      url "https://github.com/sagiller/datacode-releases/releases/download/v1.4.0/datacode-darwin-x64.zip"
      sha256 "819b4bc9061dece60413746e99a6d3ef050fc0f18bf25c945ea7d562da16dcdd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagiller/datacode-releases/releases/download/v1.4.0/datacode-linux-arm64.tar.gz"
      sha256 "dcf09ad99e323cc6a89dc02b9ae9b405efb85a6463d0ad9e18ee6c0852eb7a85"
    else
      url "https://github.com/sagiller/datacode-releases/releases/download/v1.4.0/datacode-linux-x64.tar.gz"
      sha256 "0e703bea94ccd96dd95365cf670975547c3ddfee78bd9b2585f971653aa0098c"
    end
  end

  def install
    libexec.install Dir["bin/*"]
    prefix.install "LICENSE"
    (bin/"datacode").write <<~SH
      #!/bin/sh
      export KILO_TREE_SITTER_WASM_DIR="#{libexec}/tree-sitter"
      export DATACODE_INSTALL_METHOD="brew"
      if [ "$1" = "upgrade" ]; then
        echo "DataCode is managed by Homebrew. Run: brew upgrade datacode" >&2
        exit 1
      fi
      exec "#{libexec}/datacode" "$@"
    SH
    (bin/"datacode").chmod 0755
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/datacode --version")
  end
end
