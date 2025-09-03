# Flutter 项目架构指南

本项目采用经过精炼的 **Clean Architecture + Feature-First** 架构模式，旨在实现高度解耦、易于测试和可维护的代码库。该架构强制执行一个核心依赖规则：

> **外层可以依赖内层，但内层绝不能知道外层的任何信息。**

- **Presentation (表现层)** -> 依赖 -> **Domain (领域层)**
- **Data (数据层)** -> 依赖 -> **Domain (领域层)**
- **Domain (领域层)** -> **无任何外部依赖 (架构核心)**

---

## 技术栈核心

- **状态管理**: `GetX` (使用 `GetxController` 管理页面状态)
- **网络请求**: `Dio` (作为 HTTP 客户端) + `Retrofit` (用于生成类型安全的 API 客户端)
- **JSON 序列化**: `json_serializable` (与 Retrofit 配合，实现模型的自动转换)
- **依赖注入**: `GetX` (使用 `Get.put`, `Get.lazyPut` 等进行依赖管理)
- **路由管理**: `GetX` (使用 `Get.to`, `Get.offAll` 等进行页面导航)

---

## 最终目录结构

```
lib/
├── app/                          # 应用级通用代码 (跨功能共享)
│   ├── common/                   # 通用常量、枚举、扩展方法等
│   ├── theme/                    # 全局主题和样式
│   └── widgets/                  # 全局共享组件 (如自定义对话框、通用列表项)
│
├── core/                         # 核心基础，与业务无关
│   ├── config/                   # 环境变量、日志配置
│   ├── network/                  # 网络客户端封装 (Dio 实例、拦截器、Retrofit 客户端基类)
│   ├── routing/                  # 路由管理 (定义应用的所有路由)
│   └── utils/                    # 纯粹的、无依赖的工具类 (加密、验证器)
│
├── features/                     # 核心业务模块
│   └── a_specific_feature/       # 示例：一个具体的业务模块 (如 'trade' 或 'user_profile')
│       │
│       ├── data/                 # --- 数据层 (实现细节) ---
│       │   ├── datasources/      # 数据源 (Remote: Retrofit API Service; Local: 数据库/缓存)
│       │   │   └── feature_remote_datasource.dart
│       │   ├── models/           # 数据传输模型 (DTOs)，使用 json_serializable 生成
│       │   │   └── feature_model.dart
│       │   └── repositories/     # 数据仓库的【实现】
│       │       └── feature_repository_impl.dart
│       │
│       ├── domain/               # --- 领域层 (业务核心) ---
│       │   ├── entities/         # 业务实体 (纯粹的 Dart 对象，代表核心业务)
│       │   │   └── feature_entity.dart
│       │   ├── repositories/     # 数据仓库的【抽象接口】
│       │   │   └── feature_repository.dart
│       │   └── usecases/         # 用例/交互器 (封装单一业务逻辑)
│       │       └── get_feature_data_usecase.dart
│       │
│       └── presentation/         # --- 表现层 (UI 和状态) ---
│           ├── bindings/         # GetX 依赖绑定
│           │   └── feature_binding.dart
│           ├── controllers/      # 状态管理器 (GetxController)
│           │   └── feature_controller.dart
│           ├── pages/            # 页面/屏幕
│           │   └── feature_page.dart
│           └── widgets/          # 该模块私有的、不可复用的组件
│               └── private_widget.dart
│
└── main.dart                     # 应用入口，初始化核心服务、设置全局 Binding 等
```

---

## 为什么这个结构能应对复杂性？

1.  **隔离业务核心 (Domain Layer)**
    -   `Domain` 层是整个架构的心脏。它只包含纯粹的业务逻辑（usecases）和业务对象（entities），**不依赖任何外部框架（没有 Flutter、没有 GetX、没有 Dio）**。
    -   **好处**: 业务逻辑变得非常稳定、可独立测试。无论 UI 框架或网络库如何更换，`Domain` 层都无需任何改动。

2.  **清晰的数据流与职责划分**
    -   一个典型的流程如下：
        1.  **Page (UI)**: 用户操作触发 `Controller` 的方法。
        2.  **Controller (`GetxController`)**: 调用对应的 `UseCase` 来处理业务请求。
        3.  **UseCase**: 通过 `Repository` 的抽象接口请求数据。它封装了单一、具体的业务规则。
        4.  **RepositoryImpl**: 作为 `Repository` 接口的实现，它决定从哪个 `DataSource` 获取数据。
        5.  **DataSource**: 使用 `Retrofit` 客户端调用远程 API，获取原始的 `Model` 数据。
        6.  **RepositoryImpl**: 将 `Model` (数据传输对象) 转换为业务 `Entity` (领域对象)，并返回给 `UseCase`。
        7.  **UseCase**: 可能在返回数据前，对 `Entity` 执行额外的业务逻辑，最终将结果返回给 `Controller`。
        8.  **Controller**: 更新自身的状态（例如，使用 `.obs` 变量），`GetX` 会自动刷新相关的 UI 部件。

3.  **类型安全的网络层**
    -   通过 `Retrofit` 和 `json_serializable`，我们可以将 API 定义转化为 Dart 代码。
    -   **好处**:
        -   **编译时检查**: 请求参数、URL 路径和响应模型的错误可以在编译时被发现，而不是在运行时。
        -   **代码简洁**: 无需手动编写繁琐的 `Dio` 调用和 `JSON` 解析代码。

4.  **高效的状态管理和依赖注入**
    -   `GetX` 提供了一个轻量级且高性能的解决方案。
    -   **好处**:
        -   **按需加载**: 使用 `Bindings`，`Controller` 及其依赖项只在对应页面被访问时才会被实例化。
        -   **解耦 UI 和逻辑**: `Controller` 承载了所有的业务逻辑和状态，让 `Page` 只负责渲染 UI，保持了视图层的纯净。

---

## 下一步行动计划

1.  **搭建骨架**: 在项目中创建 `core`, `app`, `features` 这些基础目录。
2.  **引入依赖**: 在 `pubspec.yaml` 中添加 `get`, `dio`, `retrofit`, `json_serializable` 等核心库。
3.  **配置网络层**: 在 `core/network/` 中设置 `Dio` 的单例、拦截器，并为 `Retrofit` 创建一个基础配置。
4.  **迁移试点**:
    -   选择一个最简单的现有功能（或创建一个新功能），按照 `Data -> Domain -> Presentation` 的完整结构进行构建。
    -   创建 `Model` 并配置 `json_serializable`。
    -   创建 `Retrofit` 数据源。
    -   实现 `Repository` 和 `UseCase`。
    -   最后，创建 `Controller`, `Binding` 和 `Page` 来展示数据。
5.  **制定规范**: 在试点成功后，将这次实践的经验总结成文档，作为团队未来开发新功能和改造旧功能的统一规范。
