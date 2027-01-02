cask "imfile" do
  version "2.3.8"
  sha256 arm:   "cfb3ebe1bf72f9be90d22b67e41a316c74104b9280c93e3852d519267d1d57d8",
         intel: "fbe76c38b3da76c5d044208c69dfe5451c2a93205a460219f56e394b7243f82e"

  on_arm do
    url "https://github.com/imfile-io/imfile-desktop/releases/download/v#{version}/imFile-#{version}-arm64.dmg"
  end
  on_intel do
    url "https://github.com/imfile-io/imfile-desktop/releases/download/v#{version}/imFile-#{version}.dmg"
  end

  name "imFile"
  desc "Feature-rich download manager"
  homepage "https://github.com/imfile-io/imfile-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "imFile.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-d", "com.apple.quarantine", "{{appdir}}/imFile.app"],
        must_succeed: false, print_stdout: false, print_stderr: false
  end

  caveats <<~EOS
    如果在 macOS 中将应用拖入 /Applications 后无法启动，请在终端运行：
      sudo xattr -d com.apple.quarantine /Applications/imFile.app

    说明：安装脚本会尝试以当前用户移除隔离属性（不使用 sudo）。如果你的安装目标是系统级 /Applications 并且操作失败，请按上面命令手动运行（需要管理员权限）。
  EOS
end
