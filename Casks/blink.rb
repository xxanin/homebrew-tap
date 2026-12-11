cask "blink" do
  version "1.0"
  sha256 "4652fb42edfc2417d96edd65a127bfe4363a93a12998bb1fc83803b70364833e"

  url "https://github.com/xxanin/blink/releases/download/v#{version}/Blink.zip"
  name "Blink"
  desc "Minimal native launcher that replaces Spotlight"
  homepage "https://github.com/xxanin/blink"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Blink.app"

  postflight_steps do
    run "/usr/bin/xattr", args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Blink.app"],
                          writable_paths: ["{{appdir}}/Blink.app"]
  end

  uninstall quit: "io.github.xxanin.blink"

  zap trash: [
    "~/Library/Application Support/Blink",
    "~/Library/Caches/io.github.xxanin.blink",
    "~/Library/Preferences/io.github.xxanin.blink.plist",
  ]
end
