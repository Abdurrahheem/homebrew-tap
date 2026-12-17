cask "until" do
  version "1.0.1"
  sha256 "8f9e6cd26fc322bcdf6496ffbabfdb280378466bffe7ff044f3b9d1f6da1232e"

  url "https://github.com/Abdurrahheem/until/releases/download/v#{version}/Until-macOS.zip"
  name "Until"
  desc "Menu bar, Notch tray, floating HUD, and widgets for tracking deadlines"
  homepage "https://github.com/Abdurrahheem/until"

  depends_on macos: ">= :sonoma"

  app "Until.app"

  postflight do
    app_path = "#{appdir}/Until.app"
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", app_path],
                   must_succeed: false
    lsregister = "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
    if File.exist?(lsregister)
      system_command lsregister,
                     args: ["-f", "-R", "-trusted", app_path],
                     must_succeed: false
    end
    system_command "/usr/bin/pluginkit",
                   args: ["-a", "#{app_path}/Contents/PlugIns/UntilWidget.appex"],
                   must_succeed: false
  end

  uninstall quit: [
    "com.abd.Until",
    "com.abd.Until.Widget",
  ]

  zap trash: [
    "~/Library/Preferences/com.abd.Until.plist",
    "~/Library/Preferences/com.abd.Until.shared.plist",
    "~/Library/Containers/com.abd.Until",
    "~/Library/Containers/com.abd.Until.Widget",
  ]
end
