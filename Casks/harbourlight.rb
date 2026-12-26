cask "harbourlight" do
  version "0.8.1"
  sha256 "a252bccccf0dfd94a66422fe7909c734a228a9d1a803f89ac33ab44934b0ceeb"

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
