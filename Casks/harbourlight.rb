cask "harbourlight" do
  version "0.9.0"
  sha256 "d7bd6da3cfa3d8f7cf77dacf03e01031e2610d88e24ba5d20d67be5bef744a65"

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
