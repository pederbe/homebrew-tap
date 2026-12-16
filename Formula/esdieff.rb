class Esdieff < Formula
  desc "SDF toolkit for connected-device models"
  homepage "https://esdieff.com"
  url "https://github.com/pederbe/esdieff/releases/download/v0.6.1/esdieff-aarch64-apple-darwin.tar.xz"
  sha256 "2f3ad56b2d683d7e12033c54a631e33016f1624f9083961af2ea9d5e31389118"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/pederbe/esdieff/releases/download/v0.6.1/esdieff-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9991469c00b8b8661e9a2f172ed8d61b23b7c64b84b70ab6069e807537a4f7ac"
    end
    on_arm do
      url "https://github.com/pederbe/esdieff/releases/download/v0.6.1/esdieff-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "11c0d6e6e7ea302612abb547823ad5b07d9262ab28cfc569df71b0392e6e3970"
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
