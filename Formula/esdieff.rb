class Esdieff < Formula
  desc "SDF toolkit for connected-device models"
  homepage "https://esdieff.com"
  url "https://github.com/pederbe/esdieff/releases/download/v0.6.0/esdieff-aarch64-apple-darwin.tar.xz"
  sha256 "7f086cbfc3f598bfb5752b87a1e9bedda9a5f0cb381eb840a966ddb65c47a0ba"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/pederbe/esdieff/releases/download/v0.6.0/esdieff-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9e33abefdf31069cbe153be8a2d276ea5903b11db46898df59ef4a3005d2ef1c"
    end
    on_arm do
      url "https://github.com/pederbe/esdieff/releases/download/v0.6.0/esdieff-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "609c22b9b04e4195499df3e8e21af64c2ace54d33495a23f2af2972f70a4f7ab"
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
