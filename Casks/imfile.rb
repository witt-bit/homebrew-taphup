cask "imfile" do
  version "2.3.5"
  sha256 arm:   "e74ab2f41b1cbbc313b73b2f6cfb0ccb0f565ed4d9c7a824c925ea9c7b6e1ed6",
         intel: "eb5c5bc4a20ffe90f3a51e8ba6f32307569f99dfd5d0b7244cf67b8f232fc20b"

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
