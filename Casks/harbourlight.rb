cask "harbourlight" do
  version "0.8.0"
  sha256 "42f6213a1ca4bdb0ca22b92c50a2451810ef95f23d78c874909829c117b8fa31"

  url "https://github.com/pilgrimagesoftware/Harbourlight/releases/download/v#{version}/Harbourlight_#{version}_aarch64.dmg"
  name "Harbourlight"
  desc "Desktop home for your web apps with isolated storage and content blocking"
  homepage "https://pilgrimagesoftware.github.io/Harbourlight/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Harbourlight.app"

  # Release builds carry an ad-hoc signature (signing-identity "-" in
  # crates/harbourlight-app/Cargo.toml, see ADR-0012), so Gatekeeper blocks a
  # quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "Harbourlight.app"], chdir: "{{appdir}}"
  end
end
