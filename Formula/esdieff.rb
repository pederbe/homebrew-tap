class Esdieff < Formula
  desc "SDF toolkit for connected-device models"
  homepage "https://esdieff.com"
  url "https://github.com/pederbe/esdieff/releases/download/v0.6.2/esdieff-aarch64-apple-darwin.tar.xz"
  sha256 "841dbb127d405914d791391b693a8b6ffe2527afa3ae6011c8f59b66ef96854c"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/pederbe/esdieff/releases/download/v0.6.2/esdieff-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aa89a7fee1b9b4721d2f3eae3b72c4396debe97f9ac8ae009076f7361fcc320c"
    end
    on_arm do
      url "https://github.com/pederbe/esdieff/releases/download/v0.6.2/esdieff-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0bf11959ac130c8bfbebe3ca5145fcb8bf2579b2a0a670cb885376796d36f9ff"
    end
  end

  def install
    bin.install "esdieff"
    doc.install "README.md", "CHANGELOG.md", "LICENSE-MIT", "LICENSE-APACHE", "THIRD-PARTY-LICENSES.md"
  end

  test do
    assert_equal "esdieff #{version}\n", shell_output("#{bin}/esdieff --version")
    (testpath/"model.sdf.json").write '{"sdfObject":{"Thermostat":{"sdfProperty":{"temperature":{"type":"number"}}}}}'
    system bin/"esdieff", "check", "model.sdf.json"
  end
end
