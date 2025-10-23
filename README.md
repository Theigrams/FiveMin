# Focus Start - 开始吧 🌱

一个帮助你克服拖延、轻松开始的极简应用

## ✨ 特色功能

- 🎯 **5分钟开始模式** - 降低心理门槛，只需开始5分钟
- 📝 **简洁任务管理** - 支持论文、实验、健身等分类
- ⏱️ **专注计时器** - 可视化进度显示
- 📊 **进度统计** - 查看累计成就
- 💾 **本地存储** - 数据安全保存在设备上

## 🎨 设计理念

**最难的不是完成，而是开始。而开始，只需要5分钟。**

这个应用专门为对抗拖延症设计，特别针对：
- 📝 写论文
- 🔬 做实验
- 💪 健身运动
- 📌 其他需要动力开始的任务

## 🚀 技术栈

- **Flutter 3.35.4** - 跨平台应用框架
- **Hive** - 轻量级本地数据库
- **Provider** - 简单高效的状态管理
- **Material Design 3** - 现代化设计系统

## 📱 运行项目

```bash
# 1. 克隆项目
git clone https://github.com/Theigrams/FiveMin.git
cd FiveMin

# 2. 安装依赖
flutter pub get

# 3. 生成 Hive 适配器（必需）
flutter pub run build_runner build --delete-conflicting-outputs

# 4. 运行应用
flutter run

# 5. 构建 Web 版本
flutter build web --release

# 6. 构建 Android APK
flutter build apk --release
```

## 📂 项目结构

```
lib/
├── main.dart                 # 应用入口
├── models/                   # 数据模型
│   ├── task.dart            # 任务模型
│   └── focus_session.dart   # 专注会话模型
├── providers/                # 状态管理
│   └── task_provider.dart   # 任务状态管理
├── screens/                  # 界面页面
│   ├── home_screen.dart     # 主页
│   ├── focus_timer_screen.dart  # 专注计时器
│   ├── stats_screen.dart    # 统计页面
│   └── add_task_dialog.dart # 添加任务对话框
└── services/                 # 服务层
    └── storage_service.dart # 本地存储服务
```

## 💡 使用指南

1. **添加任务** - 点击"添加任务"按钮，输入任务名称并选择分类
2. **开始专注** - 点击任务卡片上的"开始"按钮
3. **5分钟法则** - 告诉自己只需要开始5分钟，一旦开始，往往会自然地持续下去
4. **查看进度** - 点击统计图标查看累计成就和鼓励信息

## 🎯 核心设计

### 反拖延心理学

- **降低启动阻力** - "5分钟开始"比"完成任务"更容易接受
- **正向激励** - 每次完成都有鼓励消息，关注已完成的进步
- **可视化进度** - 直观看到时间流逝和累计成就
- **灵活控制** - 允许暂停、重置，避免完美主义陷阱

### 极简设计原则

- **简洁界面** - 只保留必要功能，不让用户感到复杂
- **温暖配色** - 浅绿色和米色，营造舒适不焦虑的氛围
- **大按钮** - 易操作，降低使用门槛
- **即时反馈** - 每个操作都有清晰的视觉反馈

## 🔧 依赖版本

```yaml
dependencies:
  flutter:
    sdk: flutter
  hive: 2.2.3
  hive_flutter: 1.1.0
  provider: 6.1.5+1
  flutter_svg: ^2.0.10+1

dev_dependencies:
  hive_generator: ^2.0.1
  build_runner: ^2.4.13
```

## 📄 许可证

MIT License

## 👨‍💻 作者

由 AI 辅助开发，专为需要克服拖延症的你设计。

---

**记住：开始，只需要5分钟。** 💪✨
