class Fastmash < Formula
  desc "Fast command-line statistics and table transformations"
  homepage "https://fastmash.io"
  url "https://github.com/pederbe/fastmash/releases/download/v0.7.3/fastmash-v0.7.3-aarch64-apple-darwin.tar.gz"
  sha256 "1609b20acbe751cf2a2ce83c19e02005b8159d31b04e7d761909d2dc84176a89"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/pederbe/fastmash/releases/download/v0.7.3/fastmash-v0.7.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "13e186384b8d7263e67429791b3b0f9014b44b326ed8bdbc0d6404c7035b2109"
    end
  end

  def install
    bin.install "fastmash"
    doc.install "README.md", "CHANGELOG.md", "LICENSE-MIT", "LICENSE-APACHE", "THIRD-PARTY-LICENSES.md"
  end

  test do
    system bin/"fastmash", "--version"
  end
end
