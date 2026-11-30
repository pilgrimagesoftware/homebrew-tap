cask "fernrohr" do
  version "0.21.0"
  sha256 "ad2f4f9fc77aaceeaba5ca4a642486206ff608d3e1b8ce12b1d52f1fc5149eb8"

  url "https://github.com/pilgrimagesoftware/Fernrohr-App/releases/download/v#{version}/Fernrohr_#{version}_aarch64.dmg"
  name "Fernrohr"
  desc "Desktop UI for Kubernetes cluster monitoring"
  homepage "https://github.com/pilgrimagesoftware/Fernrohr-App"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Fernrohr.app"

  # Release builds carry an ad-hoc signature (signing-identity "-" in
  # app/Cargo.toml) unless Developer ID credentials are set, so Gatekeeper
  # blocks a quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "Fernrohr.app"], chdir: "{{appdir}}"
  end
end
