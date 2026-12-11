cask "notify-send" do
  version "1.0"
  sha256 "a109b3b66fb7c7dbed94823d3fc34e5cac5d637c4a7c8a3608ed89bb0472b316"

  url "https://github.com/xxanin/notify-send/releases/download/v#{version}/Notify.zip"
  name "notify-send"
  desc "Linux notify-send command with native notifications"
  homepage "https://github.com/xxanin/notify-send"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Notify.app"
  binary "#{appdir}/Notify.app/Contents/MacOS/notify-send"

  postflight_steps do
    run "/usr/bin/xattr", args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Notify.app"],
                          writable_paths: ["{{appdir}}/Notify.app"]
  end

  zap trash: "~/Library/Preferences/io.github.xxanin.notify-send.plist"
end
