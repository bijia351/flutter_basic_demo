# Flutter 项目架构指南 (最佳实践版)

本项目采用经过精炼
的 **Clean Architecture + Feature-First** 架构模式，旨在实现高度解耦、易于测试和可维护的代码库。该架构强制执行一个核心依赖规则：

> **外层可以依赖内层，但内层绝不能知道外层的任何信息。**

- **Presentation (表现层)** -> 依赖 -> **Domain (领域层)**
- **Data (数据层)** -> 依赖 -> **Domain (领域层)**
- **Domain (领域层)** -> **无任何外部依赖 (架构核心)**

---

## 技术栈核心

- **状态管理**: `GetX` (使用 `GetxController` 管理页面状态)
- **网络请求**: `Dio` (作为 HTTP 客户端) + `Retrofit` (用于生成类型安全的 API 客户端)
- **JSON 序列化**: `json_serializable` + `json_annotation`
- **本地存储**: `Hive` (一个高性能的纯 Dart Key-Value 数据库)
- **数据库**: `sqflite` (一个强大的 Flutter 数据库插件)
- **依赖注入**: `GetX` (通过中央 `Injector` 管理核心依赖，通过 `Bindings` 管理页面依赖)
- **路由管理**: `GetX` (使用 `Get.to`, `Get.offAll` 等进行页面导航)

---

## 需要环境
• Java 版本（21）
• Gradle 版本（8.5）
• AGP 版本（8.3.0)
• Dart version 3.4.3
• Flutter version (3.22.2)


## 最终目录结构

```
lib/
├── app/                          # 应用级通用代码 (跨功能共享)
│   ├── common/                   # 通用常量、枚举、扩展方法等
│   ├── theme/                    # 全局主题和样式
│   └── widgets/                  # 全局共享组件
│
├── core/                         # 核心基础，与业务无关
│   ├── config/                   # 环境变量、日志配置
│   ├── di/                       # 依赖注入 (中央 Injector)
│   ├── network/                  # 网络客户端封装 (Dio 实例、拦截器)
│   ├── routing/                  # 路由管理 (AppPages, AppRoutes)
│   └── utils/                    # 工具类 (Result 类型、验证器等)
│
├── features/                     # 核心业务模块
│   └── a_specific_feature/       # 示例：一个具体的业务模块
│       │
│       ├── data/                 # --- 数据层 (实现细节) ---
│       │   ├── datasources/      # 数据源 (Remote: Retrofit API Service)
│       │   ├── models/           # 数据传输模型 (DTOs)
│       │   └── repositories/     # 数据仓库的【实现】
│       │
│       ├── domain/               # --- 领域层 (业务核心) ---
│       │   ├── entities/         # 业务实体 (纯粹的 Dart 对象)
│       │   ├── repositories/     # 数据仓库的【抽象接口】
│       │   └── usecases/         # 用例/交互器
│       │
│       └── presentation/         # --- 表现层 (UI 和状态) ---
│           ├── bindings/         # GetX 依赖绑定 (Controller, UseCase)
│           ├── controllers/      # 状态管理器 (GetxController)
│           └── pages/            # 页面/屏幕
│
└── main.dart                     # 应用入口，初始化核心服务
```

---

## 最佳实践亮点

### 1. 健壮的错误处理 (Result 类型)

我们不直接在代码中抛出和捕捉 `Exception`，而是使用一个自定义的 `Result` 密封类来封装操作结果。

-   **定义**: 在 `core/utils/result.dart` 中定义了 `Result<Success, Failure>`。
-   **流程**: `Repository` 层返回 `Future<Result<...>>`。`UseCase` 层透传它。`Controller` 层使用 `switch` 表达式来优雅地处理成功或失败的情况，并更新 UI 状态。
-   **好处**:
    -   **类型安全**: 强制开发者处理失败情况，避免了忘记 `try-catch` 导致的运行时崩溃。
    -   **代码清晰**: 数据流是线性的，没有了 `try-catch` 块的嵌套，代码更易读。

### 2. 分层的依赖注入

我们结合了中央依赖注入和模块化绑定的优点：

-   **中央 Injector (`core/di/injector.dart`)**:
    -   负责注册应用级的单例依赖，主要是 `Data` 层的 `DataSource` 和 `Repository` 实现。
    -   在 `main.dart` 中一次性初始化。
    -   使用 `fenix: true` 确保核心依赖在被意外移除后能够重建。
-   **模块化 Bindings (`features/.../bindings`)**:
    -   每个功能模块的 `Binding` 只负责注册该模块所需的 `UseCase` 和 `Controller`。
    -   依赖于已经在中央 `Injector` 中注册好的 `Repository`。
-   **好处**:
    -   **职责清晰**: 全局依赖和页面依赖分离，易于管理。
    -   **懒加载**: 页面相关的依赖（Controller, UseCase）只有在访问该页面时才会被实例化，节省资源。

### 3. 清晰的数据流

一个典型的流程如下：

1.  **Page (UI)**: 用户操作触发 `Controller` 的方法。
2.  **Controller**: 调用 `UseCase`。
3.  **UseCase**: 通过 `Get.find<Repository>()` 获取仓库实例，并调用其方法。
4.  **RepositoryImpl**: 调用 `DataSource` 获取数据，并将网络请求的成功或失败结果封装成 `Result` 对象返回。
5.  **Controller**: 接收 `Result` 对象，通过 `switch` 判断是 `Success` 还是 `Failure`，并更新对应的 `.obs` 状态变量。
6.  **Page (UI)**: `Obx` 组件监听到状态变化，自动刷新 UI。

### 4. 环境配置

-   所有环境相关（特别是 `baseUrl`）的常量都集中在 `core/config/env.dart` 中。
-   **好处**: 方便未来通过 `flutter_dotenv` 或编译时变量等方式，轻松实现开发、测试、生产环境的切换。

### 5. 抽象化的本地存储

-   **封装**: 我们没有直接在业务代码中使用 `Hive`，而是在 `core/storage/storage_service.dart` 中创建了一个 `StorageService` 进行封装。
-   **好处**:
    -   **解耦**: 业务代码只依赖 `StorageService` 提供的接口 (`get`, `set`, `delete`)，完全不知道底层用的是 `Hive`。
    -   **易于替换**: 未来如果想更换为 `MMKV` 或 `shared_preferences`，只需要修改 `StorageService` 内部的实现，业务代码一行都不用改。

---

## 遵循以下步骤

项目当前已包含 `home`, `posts`, `settings`, `database` 四个模块作为最佳实践的完整示例。后续开发新功能时，应遵循以下步骤：

1.  在 `features` 目录下创建新的功能模块。
2.  按照 `Domain -> Data -> Presentation` 的顺序创建文件。
3.  在 `Domain` 层定义 `Entity`, `Repository` 接口和 `UseCase`。
4.  在 `Data` 层创建 `Model`, `DataSource` 和 `Repository` 实现。
5.  在 `core/di/injector.dart` 中注册新的 `DataSource` 和 `Repository`。
6.  在 `Presentation` 层创建 `Controller`, `Binding` 和 `Page`。
7.  在 `core/routing/` 中添加新页面的路由。
8.  从 `HomePage` 或其他页面添加入口以导航到新页面。

## 截图展示
![img.png](screenshort/img.png)
![img_1.png](screenshort/img_1.png)
![img_2.png](screenshort/img_2.png)
![img_3.png](screenshort/img_3.png)