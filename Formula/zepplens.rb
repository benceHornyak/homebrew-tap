class Zepplens < Formula
  desc "Archive Zepp health data locally and explore it through a dashboard or MCP"
  homepage "https://github.com/benceHornyak/zepplens"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/benceHornyak/zepplens/releases/download/v0.1.0/zepplens-darwin-arm64.tar.gz"
    sha256 "ef1ab6fab0cd76f7729134d401b3985a5e12e92b20402e515ea03220c6cfa9f7"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/benceHornyak/zepplens/releases/download/v0.1.0/zepplens-linux-x64.tar.gz"
    sha256 "405314346948cac5b2062fc1c5946dc85efd7869c24e29f71324182078465f38"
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
