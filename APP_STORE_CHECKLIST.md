# App Store 上架清单

> 按顺序执行。每步完成后打 ✅。

---

## 阶段 0: 注册 Apple Developer Program

- [ ] 访问 [developer.apple.com](https://developer.apple.com)
- [ ] 注册 Apple ID（如无），开启双重认证
- [ ] 订阅 Apple Developer Program（$99/年）
- [ ] 等待审核通过（通常 1–2 天）
- [ ] 在 App Store Connect 中确认账号激活

---

## 阶段 1: App 打包准备

### 1.1 代码
- [ ] 在 Xcode 中编译通过（⌘B），0 errors 0 warnings
- [ ] 真机测试至少一次（iPhone + iPad）
- [ ] 确认所有 UI 在 4.7"–6.7" 屏幕上正常
- [ ] 横竖屏都测试

### 1.2 App 图标
- [ ] 制作 1024×1024 PNG 图标
- [ ] 拖入 Xcode → Assets.xcassets → AppIcon
- [ ] 确认图标在模拟器/真机 Home Screen 上清晰

### 1.3 版本信息
- [ ] `CFBundleShortVersionString` = `1.0`（或你的版本号）
- [ ] `CFBundleVersion` = `1`（build number）
- [ ] `CFBundleDisplayName` = `WaveLab`

---

## 阶段 2: App Store Connect 配置

登录 [appstoreconnect.apple.com](https://appstoreconnect.apple.com)：

### 2.1 新建 App
- [ ] **My Apps → + → New App**
- [ ] Platform: iOS
- [ ] Name: `WaveLab — 双缝干涉实验`
- [ ] Primary Language: `Simplified Chinese`（面向中文用户）
- [ ] Bundle ID: `com.wavelab.interference`（与 Xcode 一致）
- [ ] SKU: `wavelab-ios-001`

### 2.2 App 信息
- [ ] **Subtitle**: `A-Level Physics Wave Lab`（30字以内）
- [ ] **Category**: Primary → `Education`, Secondary → `Reference`
- [ ] **Content Rights**: 选择不包含第三方内容
- [ ] **Age Rating**: 4+（无敏感内容）

### 2.3 定价与上架地区
- [ ] **Price**: 一次性付费买断（建议 ¥18–30 / $2.99–4.99 档位，App Store Connect 定价矩阵里选对应 tier）
- [ ] **Availability**: 选择目标地区（建议先全选，后续可改）

---

## 阶段 3: 准备素材

### 3.1 截图（必须）
需要以下尺寸的 screenshot（可用 Xcode Simulator 截图后 resize）：

| 设备 | 尺寸 | 数量（最少） |
|------|------|-------------|
| iPhone 6.7" (Pro Max) | 1290×2796 | 3-5 |
| iPhone 6.5" (Pro) | 1242×2688 | 3-5 |
| iPhone 5.5" (Plus) | 1242×2208 | 3-5 |
| iPad 12.9" | 2048×2732 | 3-5 |

> 💡 可以先用 6.7" 截图，在 App Store Connect 里让系统自动 resize 其他尺寸。
> 截图内容建议：主界面波场、调参滑块、干涉条纹、横屏模式、iPad 布局。

### 3.2 App 预览视频（可选但推荐）
- [ ] 30秒内竖屏视频，展示：调参 → 波场变化 → 条纹移动
- [ ] 可用 QuickTime + Simulator 录制

### 3.3 描述文案
- [ ] **Description** (4000字以内):
  ```
  WaveLab 是一款面向 A-Level 物理学师生的交互式双缝干涉实验模拟器。
  
  实时模拟杨氏双缝实验中的波传播与干涉图样，支持调节缝间距、波长、振幅和动画速度，直观展示波的叠加原理和干涉条纹的形成。
  
  核心功能：
  • 2D 波场实时渲染 —— 观察两列圆波从双缝出发并相互干涉
  • 检测屏幕干涉图样 —— 明暗条纹随参数实时变化
  • 四个可调参数 —— 缝间距 d、波长 λ、振幅 A、动画速度
  • 支持 iPhone 和 iPad，深色模式优化
  • 无广告，一次购买永久使用
  
  适合：
  • A-Level / AP Physics 2 学生自主探究波动光学
  • 物理教师在课堂演示双缝干涉实验
  • 对波动光学感兴趣的自学者
  ```

- [ ] **Promotional Text** (170字以内): `实时交互式杨氏双缝干涉模拟器 — A-Level 物理教学的得力助手`
- [ ] **Keywords**: `物理,双缝,干涉,波动,光学,A-Level,Wave,Interference,Physics,Lab,实验,衍射,杨氏,Young`

### 3.4 隐私政策 URL
- [ ] 准备一个隐私政策页面（可以用 GitHub Pages / Notion / 腾讯文档）
  - App 不收集任何用户数据
  - 无需登录
  - 无第三方分析
  - 模版见下方 ↓

**隐私政策模版**：
```
# WaveLab Privacy Policy

**Last updated: [日期]**

WaveLab does not collect, store, or transmit any personal data.

- No account required
- No analytics or tracking
- No third-party services
- No data leaves your device

This app is a standalone physics simulation tool for educational purposes.

If you have questions, contact: [你的邮箱]
```

### 3.5 技术支持 URL
- [ ] 同上，可以用同一个 GitHub Pages 链接，或单独页面

---

## 阶段 4: 构建与上传

### 4.1 归档 (Archive)
- [ ] Xcode → **Product → Archive**
- [ ] 等待构建完成，Organizer 窗口自动弹出

### 4.2 上传
- [ ] 在 Organizer 中选择刚生成的 Archive
- [ ] **Distribute App → App Store Connect → Upload**
- [ ] 选择自动管理签名
- [ ] 等待上传完成（通常 5–15 分钟）

### 4.3 App Store Connect 中处理
- [ ] 等待 App Store Connect 处理完成（约 30 分钟）
- [ ] 在 **TestFlight** 标签页找到构建版本
- [ ] 添加内部测试员（你自己），先通过 TestFlight 测试

---

## 阶段 5: TestFlight 内测

- [ ] 在 iPhone 上安装 TestFlight app
- [ ] 接受测试邀请，安装 WaveLab
- [ ] 完整走一遍使用流程
- [ ] 确认无 crash、无 UI 错位、无性能问题

---

## 阶段 6: 提交审核

- [ ] 回到 App Store Connect → **App Store** 标签页
- [ ] 选择构建版本（刚上传的）
- [ ] 确认所有必填字段已填写
- [ ] 点击 **Submit for Review**
- [ ] 等待审核（通常 1–3 天）

### 常见拒审原因（提前规避）
- ❌ App 功能太少（"最小功能"条款）— 我们已经是一个完整的交互实验，问题不大
- ❌ 只有网页套壳 — 我们是原生 SwiftUI，没问题
- ❌ 截图与实际不符 — 截图必须真实
- ❌ 隐私政策缺失 — 已准备模版
- ❌ 崩溃 — TestFlight 测过就行

---

## 上架后

- [ ] 监控 App Store Connect → App Analytics
- [ ] 收集用户评价和反馈
- [ ] 规划 v1.1：添加更多物理实验（驻波/衍射光栅）
- [ ] 规划 v2.0：题库 + 付费解锁
