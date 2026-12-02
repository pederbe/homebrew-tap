class Esdieff < Formula
  desc "SDF toolkit for connected-device models"
  homepage "https://esdieff.com"
  url "https://github.com/pederbe/esdieff/releases/download/v0.5.2/esdieff-aarch64-apple-darwin.tar.xz"
  sha256 "ce73b5036a57bd0c4376b09a17627da42219c90a98fc32c4aa434f0fdc3a3c94"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/pederbe/esdieff/releases/download/v0.5.2/esdieff-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "22bfc20605e8805f7e56b536854739ecffdbacd51abf8e46b874f375abd7fd98"
    end
    on_arm do
      url "https://github.com/pederbe/esdieff/releases/download/v0.5.2/esdieff-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2ee21e5d6649204520f7254c69364775496db82148bf27caa4b0566857d323ca"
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
