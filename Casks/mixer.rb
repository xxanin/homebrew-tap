cask "mixer" do
  version "1.0"
  sha256 "fe3fd2907d0986581f42d099c990a08e99f92b5367e933ee76b0f7d60134d178"

  url "https://github.com/xxanin/mixer/releases/download/v#{version}/Mixer.zip"
  name "Mixer"
  desc "Per-app volume and the classic volume HUD in the menu bar"
  homepage "https://github.com/xxanin/mixer"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mixer.app"

  postflight_steps do
    run "/usr/bin/xattr", args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Mixer.app"],
                          writable_paths: ["{{appdir}}/Mixer.app"]
  end

  uninstall quit: "io.github.xxanin.mixer"

  zap trash: "~/Library/Preferences/io.github.xxanin.mixer.plist"
end
