class Zepplens < Formula
  desc "Archive Zepp health data locally and explore it through a dashboard or MCP"
  homepage "https://github.com/benceHornyak/zepplens"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/benceHornyak/zepplens/releases/download/v0.1.0/zepplens-darwin-arm64.tar.gz"
    sha256 "9da3f073c706ded1c646e559cddeed7280434224caf6b41d9702d42f1eef61b7"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/benceHornyak/zepplens/releases/download/v0.1.0/zepplens-linux-x64.tar.gz"
    sha256 "452f021d3443cd7713cf14cfbcfb766e54a84dbb9ac7e2cba3b54dfe94f93f52"
    depends_on arch: :x86_64
  end

  def install
    bin.install "zepplens"
    doc.install "THIRD_PARTY_NOTICES.md", "RUNTIME.md"
    libexec.install "zepplens.js"
  end

  def caveats
    <<~EOS
      Run zepplens setup --open to connect your account.
      Keep your HAR private and delete it after verification.
    EOS
  end

  test do
    assert_equal "zepplens #{version}", shell_output("#{bin}/zepplens version").strip
  end
end
