# Homebrew Cask for ClashMac (source: 666OS/ClashMac)
cask "clash-mac" do
  version "27.1.9"
  sha256 "32479cca305b0e1477450b02233d18e75c162a9b98e8ea0a1077329d64dc07d7"

  # 上游 27.x 起只发布通用二进制（arm64 + x86_64），不再分架构提供 zip。
  url "https://github.com/666OS/ClashMac/releases/download/#{version}/ClashMac-#{version}.zip"
  name "Clash for macOS"
  desc "GUI client for Clash (packaged by 666OS/ClashMac)"
  homepage "https://github.com/666OS/ClashMac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "ClashMac.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-r", "-d", "com.apple.quarantine", "{{appdir}}/ClashMac.app"],
        must_succeed: false, print_stdout: false, print_stderr: false
  end

  uninstall delete: "#{appdir}/ClashMac.app"

  zap trash: [
    "~/Library/Application Support/app.clashmac",
    "~/Library/Application Support/ClashMac",
    "~/Library/Caches/app.clashmac",
    "~/Library/Preferences/app.clashmac.plist",
  ]

  caveats <<~EOS
    如果 macOS Gatekeeper 在安装后仍阻止应用打开，请尝试：
    1. 打开“系统设置”→“隐私与安全”，在“安全性与隐私”中允许该应用；
    2. 在 Finder 中对应用右键，选择“打开”，在弹窗中选择“打开”以绕过限制；
    3. 需要时可在终端运行：sudo xattr -r -d com.apple.quarantine "/Applications/ClashMac.app"
  EOS
end
