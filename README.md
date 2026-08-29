# WaveLab — Young's Double-Slit iOS App

A-Level 物理教学工具：杨氏双缝干涉实验的实时交互模拟。

## Requirements

- macOS 14+ with Xcode 15+
- Apple Developer Program ($99/yr — 上架必须)
- [xcodegen](https://github.com/yonaskolb/XcodeGen) (optional, for project generation)

## Quick Start

### Method 1: xcodegen (推荐)

```bash
# 安装 xcodegen
brew install xcodegen

# 在项目根目录生成 .xcodeproj
cd wavelab-ios
xcodegen generate

# 打开项目
open WaveLab.xcodeproj
```

### Method 2: 手动创建 Xcode 项目

1. 打开 Xcode → **File → New → Project → iOS → App**
2. Product Name: `WaveLab`
3. Interface: **SwiftUI**
4. Language: **Swift**
5. 保存到任意位置
6. 删除自动生成的 `ContentView.swift` 和 `WaveLabApp.swift`
7. 将 `WaveLab/` 目录下的所有文件和文件夹拖入 Xcode 项目

### Run on Simulator

1. 选择 scheme: `WaveLab` → 目标设备: `iPhone 15 Pro`
2. **Product → Run** (⌘R)

### Run on Real Device

1. 连接 iPhone，在 Xcode 中选择你的设备
2. 在 `project.yml` 中填入你的 `DEVELOPMENT_TEAM` (或直接在 Xcode → Signing & Capabilities 中设置)
3. **Product → Run**

## App Icon

目前 `AppIcon.appiconset` 只配置了 1024×1024 占位槽。需要制作一张图标：

**快速做法**（用 AI 生成或自己设计）:
1. 设计一张 1024×1024 的 PNG，深蓝/紫色背景 + 白色波形/干涉条纹
2. 拖入 Xcode → Assets.xcassets → AppIcon
3. Xcode 会自动生成所有需要的尺寸

## Architecture

```
WaveLab/
├── WaveLabApp.swift         # @main entry
├── ContentView.swift        # Root layout
├── Info.plist               # App metadata
├── Models/
│   └── WaveEngine.swift     # Physics: 2D wave field + screen pattern
├── Views/
│   ├── WaveFieldView.swift          # 2D Canvas — real-time wave animation
│   ├── InterferencePatternView.swift # 1D intensity graph
│   └── ControlPanel.swift           # Parameter sliders (d, λ, A, speed)
└── Assets.xcassets/         # App icon + accent color
```

## Physics Model

- Two coherent point sources (slits S₁, S₂)
- Circular waves: ψ(r,t) = (A/√r) · sin(kr − ωt)
- Superposition at each pixel: ψ_total = ψ₁ + ψ₂
- Screen intensity: I ∝ cos²(Δφ/2) where Δφ comes from exact path difference
- Fringe spacing: Δx = λL/d

## Controls

| Parameter | Range | Description |
|-----------|-------|-------------|
| Slit Separation d | 10–80 | Distance between the two slits |
| Wavelength λ | 6–30 | Wave spacing (colour-coded) |
| Amplitude A | 0.3–1.0 | Wave height scaling |
| Animation Speed | 0.2×–3.0× | Playback rate |
