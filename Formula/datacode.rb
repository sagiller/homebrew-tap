# typed: false
# frozen_string_literal: true

# Generated from the immutable DataCode Runtime manifest. Do not edit manually.
class Datacode < Formula
  desc "AI coding agent for the terminal"
  homepage "https://github.com/sagiller/datacode-releases"
  license "MIT"
  version "1.5.0"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagiller/datacode-releases/releases/download/v1.5.0/datacode-darwin-arm64.zip"
      sha256 "7f488a67a9593e03028699bf6290a4afb89359a15f1d3028a21f57fcaf2c24eb"
    else
      url "https://github.com/sagiller/datacode-releases/releases/download/v1.5.0/datacode-darwin-x64.zip"
      sha256 "985c88b094792a5dd39e2e36422aa1caee5e613eb457fd9000ca45db0345a8f4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagiller/datacode-releases/releases/download/v1.5.0/datacode-linux-arm64.tar.gz"
      sha256 "92a0e20c9830ce3a097c1739b9fc7c611557e6546f0c988487a649d75de4d221"
    else
      url "https://github.com/sagiller/datacode-releases/releases/download/v1.5.0/datacode-linux-x64.tar.gz"
      sha256 "9f3a3e5c0803a10e2189c42334854f4e51516d661623c7cecbf66199e051d855"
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
