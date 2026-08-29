# WaveLab — Wave Superposition iOS App

A-Level 物理教学工具：**波的叠加（wave superposition）**交互实验。一次性付费买断，支持 iPhone 和 iPad，完全离线可用。

## Requirements

- macOS 14+ with Xcode 15+
- Apple Developer Program ($99/yr — 上架必须)
- [xcodegen](https://github.com/yonaskolb/XcodeGen) (optional, for project generation)

## 从 GitHub 克隆（Mac 上首次使用）

```bash
git clone https://github.com/MXYs/wavelab-ios.git
cd wavelab-ios
```

## Quick Start

```bash
# 安装 xcodegen（没有 brew 就直接下载二进制，见下）
brew install xcodegen   # 或手动下载 https://github.com/yonaskolb/XcodeGen/releases

# 生成 .xcodeproj
xcodegen generate

# 打开项目
open WaveLab.xcodeproj
```

无 brew 时安装 xcodegen：
```bash
cd ~/Downloads
curl -L -o xcodegen.zip https://github.com/yonaskolb/XcodeGen/releases/download/2.46.0/xcodegen.zip
unzip -o xcodegen.zip -d xcodegen
BIN=$(find ~/Downloads/xcodegen -type f -name xcodegen | head -1)
sudo cp "$BIN" /usr/local/bin/
xcodegen --version
```

## Run

1. 选择 scheme: `WaveLab` → 目标设备: `iPhone 15 Pro`（或你的 iPad）
2. **Product → Run** (⌘R)

## 架构

```
WaveLab/
├── WaveLabApp.swift         # @main entry
├── ContentView.swift        # WKWebView 壳（加载本地 HTML，离线可用）
├── Info.plist               # App metadata
├── web/
│   └── index.html           # 波的叠加交互演示（单文件，含物理引擎）
└── Assets.xcassets/         # App icon + accent color
```

- **壳工程**：`ContentView.swift` 用 WKWebView 加载打包进 App 的 `web/index.html`，零网络依赖，教室无网也能用
- **演示内容**：两列波叠加 —— 振幅 / 相位差 / 频率调节，相长干涉、相消干涉、拍频、部分叠加、不同振幅 5 个预设
- **触摸适配**：画布拖动已用 Pointer Events，iPhone/iPad 直接手指拖动观察线
- **本地存储安全**：所有 localStorage 调用已包 try/catch 兜底，WKWebView 本地加载不崩溃

## App Icon

已配置 1024×1024 正式图标：深蓝背景 + 蓝/红/绿三波叠加（constructive interference），与 App 内 Canvas 配色一致。如果想换：

1. 设计一张 1024×1024 的 PNG，**全幅无圆角、不要文字**（iOS 系统会自动加圆角，App Store 也禁文字水印）
2. 拖入 Xcode → Assets.xcassets → AppIcon
3. Xcode 会自动生成所有需要的尺寸

## Controls

| 参数 | 范围 | 说明 |
|------|------|------|
| Wave 1 / Wave 2 Amplitude | 0.1–2.5 | 两列波振幅 |
| Phase Difference | 0–360° | 两列波相位差 |
| Wave 1 / Wave 2 Frequency | 0.3–3.5 Hz | 两列波频率 |
| Observer x₀ | 0.3–5.7 | 观察点位置（可拖动竖线） |
| 预设 | — | Constructive / Destructive / Beat / Partial / Diff. Amplitudes |
