# Snap Pilot

Windows 本地截图小工具。使用 C#、Windows Forms 和系统自带的 .NET Framework，无第三方依赖，不联网。

## 启动与使用

双击 `dist/SnapPilot.exe` 启动，也可右键 `dist/SnapPilot.exe` 创建桌面快捷方式或固定到任务栏（程序已内嵌 `assets/SnapPilot.ico` 多尺寸图标）。程序运行期间可使用全局快捷键 **Ctrl + Alt + A**。

1. 点击「开始截图」或按快捷键，屏幕冻结并进入框选。
2. 按住鼠标左键拖动，松开后显示标注工具栏；再次拖动可重新框选。
3. 使用工具栏图标绘制矩形、椭圆、自由手绘线条、箭头或文字，可选颜色并撤销标注；悬停图标查看说明。
4. 按 **Enter** 或 **Ctrl + C** 复制（包含标注），按 **Ctrl + S** 选择位置保存 PNG；取消保存对话框后可继续操作当前选区。
5. 按 **Esc** 或在截图区域右键取消截图。

最小化主窗口后快捷键仍可用，关闭主窗口即退出。快捷键被其他程序占用时，窗口会提示，仍可点击按钮截图。

## 构建与验证

适用于具有 .NET Framework 4.x 的 64 位 Windows。构建无需 .NET SDK。

在允许执行本地 PowerShell 脚本的环境中运行：

```powershell
.\scripts\build.ps1
.\scripts\test.ps1
```

如果系统策略禁止脚本，可在项目根目录直接执行以下命令，无需修改执行策略：

```powershell
New-Item -ItemType Directory -Force -Path dist | Out-Null
& "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 /win32icon:assets\SnapPilot.ico /reference:System.Windows.Forms.dll /reference:System.Drawing.dll /out:dist\SnapPilot.exe .\src\Program.cs
& .\dist\SnapPilot.exe --self-test | Out-Host
```

自动验证覆盖反向拖拽、越界裁剪、空选区、单像素选区、PNG 编解码后的尺寸和像素。自动验证不读取屏幕、不改剪贴板。

人工验收：

- 最小化后使用快捷键，确认主窗口未被截入。
- 正向及反向框选，复制后粘贴，核对图片内容与尺寸。
- 保存 PNG 后打开，核对图片；取消保存后重试。
- 空点击不导出，Esc 和右键均能取消；连续截图后可正常退出。
- 使用多屏或不同缩放比例时，核对选区位置和图片像素是否一致。

当前尚未完成上述人工桌面交互验收。首版不包含 OCR、长截图、录屏或云同步。

## 实现依据

- 全局快捷键使用微软 [RegisterHotKey 文档](https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-registerhotkey) 中的注册、消息和释放机制。
- 屏幕捕获使用微软 [Graphics.CopyFromScreen 文档](https://learn.microsoft.com/en-us/dotnet/api/system.drawing.graphics.copyfromscreen?view=netframework-4.8.1) 中的屏幕坐标和目标图像坐标约定。
