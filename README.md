# BaseRepoIOS

Base project iOS: **SwiftUI**, **iOS 16+**, **MVVM**, tổ chức thư mục **feature-first**, điều hướng bằng **Coordinator**. Thư viện ngoài (nếu cần) thêm bằng **Swift Package Manager**.

## Yêu cầu

| Công cụ | Phiên bản | Ghi chú |
| --- | --- | --- |
| macOS | 14 (Sonoma) trở lên | để chạy được Xcode 15+ |
| Xcode | 15 trở lên | project dùng Swift 5.9 và String Catalog (`.xcstrings`) |
| iOS | 16.0 trở lên | deployment target |
| [XcodeGen](https://github.com/yonaskolb/XcodeGen) | bản mới nhất | sinh file `.xcodeproj` từ `project.yml` |
| [Homebrew](https://brew.sh) | | để cài XcodeGen |

Project chưa dùng thư viện ngoài nào, nên không cần CocoaPods hay bước tải package.

> File `.xcodeproj` **không** được commit vào git (đã nằm trong `.gitignore`). Sau khi clone luôn phải chạy `xcodegen` để tạo ra nó.

## 1. Clone về và chạy dự án

```bash
# Cài XcodeGen (chỉ cần một lần trên máy)
brew install xcodegen

# Clone repo
git clone https://github.com/vanh6803/BaseRepoIOS.git
cd BaseRepoIOS

# Sinh project và mở Xcode
xcodegen
open BaseApp.xcodeproj
```

Trong Xcode:

1. Chọn scheme **BaseApp** và một simulator iPhone (iOS 16+).
2. Bấm **Run** (`⌘R`) để chạy app, **Test** (`⌘U`) để chạy unit test.
3. Muốn chạy trên máy thật: vào target **BaseApp** > **Signing & Capabilities**, chọn **Team** của bạn. Vì `.xcodeproj` bị sinh lại mỗi lần chạy `xcodegen`, nên ghi Team vào `project.yml` để khỏi chọn lại (xem mục [Ký app](#ký-app-signing)).

Chạy bằng dòng lệnh (không cần mở Xcode):

```bash
xcodebuild test \
  -project BaseApp.xcodeproj \
  -scheme BaseApp \
  -destination 'platform=iOS Simulator,name=iPhone 15'
```

### Lưu ý khi làm việc hằng ngày

- Chạy lại `xcodegen` mỗi khi **thêm, xoá hoặc đổi tên file/thư mục**, hoặc khi sửa `project.yml`. Nếu đang mở Xcode, Xcode sẽ tự nạp lại project.
- Mọi thay đổi cấu hình (bundle id, version, build setting, thêm package SPM) sửa trong `project.yml`, **không** sửa trong Xcode, vì lần chạy `xcodegen` sau sẽ ghi đè.
- Sau khi `git pull` có file mới, chạy lại `xcodegen`.
- App mẫu gọi API công khai `jsonplaceholder.typicode.com`, nên cần có mạng.

### Ký app (signing)

Thêm `DEVELOPMENT_TEAM` vào target app trong `project.yml`:

```yaml
targets:
  BaseApp:
    settings:
      base:
        PRODUCT_BUNDLE_IDENTIFIER: com.dev.baseapp
        DEVELOPMENT_TEAM: ABCDE12345   # Team ID trong developer.apple.com > Membership
        CODE_SIGN_STYLE: Automatic
```

### Thêm thư viện qua Swift Package Manager

Khai báo trong `project.yml` rồi chạy lại `xcodegen`:

```yaml
packages:
  Kingfisher:
    url: https://github.com/onevcat/Kingfisher
    from: 7.0.0

targets:
  BaseApp:
    dependencies:
      - package: Kingfisher
```

## 2. Dùng base này để tạo dự án mới

Có hai cách. Cách A tự động hoàn toàn, cách B dùng khi không muốn tạo repo bằng template hoặc muốn tự đặt tên.

### Cách A: GitHub "Use this template" (khuyên dùng)

> Yêu cầu: repo `BaseRepoIOS` đã được bật **Settings > General > Template repository**.

1. Trên trang repo, bấm **Use this template** > **Create a new repository**, đặt tên repo mới, ví dụ `my-shop`.
2. Workflow **Template setup** (`.github/workflows/template-setup.yml`) tự chạy trên repo mới:
   - đổi `BaseApp` thành tên repo dạng PascalCase (`my-shop` thành `MyShop`), gồm tên thư mục, target, scheme, `@testable import`;
   - đổi bundle id thành `com.dev.<tên viết thường>` (`com.dev.myshop`);
   - xoá `.github/template-marker` và tự commit lên `main`.
3. Đợi khoảng 1 phút (xem tab **Actions** của repo mới), rồi clone về:

```bash
git clone https://github.com/<user>/my-shop.git
cd my-shop
xcodegen
open MyShop.xcodeproj
```

Nếu workflow không chạy hoặc bị lỗi quyền ghi: vào **Settings > Actions > General** của repo mới, bật Actions và chọn **Workflow permissions > Read and write permissions**, rồi vào tab **Actions** > **Template setup** > **Run workflow**. Hoặc đổi tên thủ công theo cách B, bước 3.

### Cách B: Clone rồi đổi tên thủ công

```bash
# 1. Clone base về thư mục mới
git clone https://github.com/vanh6803/BaseRepoIOS.git MyShop
cd MyShop

# 2. Cắt liên kết với repo base, trỏ sang repo mới (tạo repo trống trên GitHub trước)
git remote remove origin
git remote add origin https://github.com/<user>/MyShop.git
#    Muốn bắt đầu lịch sử git sạch thì thay bước 2 bằng:
#    rm -rf .git && git init -b main && git remote add origin https://github.com/<user>/MyShop.git

# 3. Đổi tên project: <TênMới> [bundle_prefix]
./scripts/rename.sh MyShop com.mycompany     # bundle id: com.mycompany.myshop

# 4. Xoá marker để workflow template không đổi tên lần nữa khi push
git rm .github/template-marker

# 5. Sinh project, kiểm tra build, rồi commit và push
xcodegen
open MyShop.xcodeproj
git add -A
git commit -m "Khởi tạo MyShop từ BaseRepoIOS"
git push -u origin main
```

`scripts/rename.sh` làm gì:

- Thay `BaseApp` bằng tên mới và `com.dev.baseapp` bằng bundle id mới trong mọi file được git theo dõi (`project.yml`, file Swift, README...).
- Đổi tên thư mục `BaseApp/` và `BaseAppTests/`.
- Tên được chuẩn hoá thành PascalCase hợp lệ cho Swift (`my-shop` thành `MyShop`). Bỏ trống `bundle_prefix` thì dùng `com.dev`.
- Script cần chạy trong một git repo và chỉ đổi file đã được git theo dõi, nên chạy **trước** khi thêm file mới.

> Quan trọng: nếu không xoá `.github/template-marker` mà push lên repo mới, workflow sẽ đổi tên project một lần nữa theo tên repo.

### Việc cần làm sau khi tạo dự án mới

Kiểm tra lần lượt:

- [ ] **Tên hiển thị**: `INFOPLIST_KEY_CFBundleDisplayName` trong `project.yml` (mặc định bằng tên project, có thể đổi sang tên có dấu cách, tiếng Việt).
- [ ] **Bundle id**: `PRODUCT_BUNDLE_IDENTIFIER` của target app và target test trong `project.yml`, khớp với App ID trên Apple Developer.
- [ ] **Team ký app**: thêm `DEVELOPMENT_TEAM` (xem [Ký app](#ký-app-signing)).
- [ ] **Version**: `MARKETING_VERSION` và `CURRENT_PROJECT_VERSION` trong `project.yml`.
- [ ] **Icon và màu chủ đạo**: `Resources/Assets.xcassets/AppIcon.appiconset`, `AccentColor.colorset`. Màu, font, khoảng cách trong `Core/DesignSystem/`.
- [ ] **API**: đổi `baseURL` trong `Core/Networking/APIConfig.swift`.
- [ ] **Splash**: đổi logo (`Splash/Components/SplashLogo.swift`), chữ (`SplashTitle`), màu splash trong `Core/DesignSystem/Tokens/Colors.swift`.
- [ ] **In-App Purchase**: điền product ID vào `Constants.Purchase.productIDs`.
- [ ] **Xoá code mẫu** (khi đã có màn hình thật):
  - `Features/Home/`, `Features/PostDetail/`, `Features/Settings/` (hoặc giữ lại làm khung và sửa);
  - `Data/Models/Post.swift`, `Data/Endpoints/PostEndpoint.swift`, `Data/Services/PostService.swift`;
  - `<Tên>Tests/Mocks/MockPostService.swift`, `<Tên>Tests/Features/HomeViewModelTests.swift`;
  - các `case` tương ứng trong `AppRoute` và `RouterConfig.view(for:)`, đổi `router.setRoot(.home)` trong `SplashViewModel` sang màn chính của app.
- [ ] **File của template** không cần nữa: `.github/workflows/template-setup.yml`, và có thể cả `scripts/rename.sh`.
- [ ] **README**: sửa tiêu đề, mô tả, URL clone cho dự án mới.
- [ ] Chạy lại `xcodegen`, build và chạy test (`⌘U`) để chắc mọi thứ còn chạy.

## Cấu trúc thư mục

```
BaseRepoIOS/
├── project.yml                     # cấu hình XcodeGen
├── AGENTS.md                       # quy tắc cho coding agent (CLAUDE.md import file này)
├── .claude/rules/                  # quy ước theo loại file, tự nạp theo đường dẫn
├── .claude/skills/                 # quy trình: component adaptive, tạo feature, review
├── scripts/check-adaptive.sh       # kiểm tra API iOS 26 chỉ nằm trong Adaptive/
├── BaseApp/
│   ├── App/
│   │   ├── MainApp.swift           # @main, mở RootView
│   │   ├── RootView.swift          # view gốc: NavigationStack + Coordinator, giữ ViewModel global
│   │   ├── ViewModels/             # ViewModel scope global (sống suốt app)
│   │   │   ├── AppStateViewModel.swift  # trạng thái chung (đang để trống)
│   │   │   └── PurchaseViewModel.swift  # In-App Purchase (StoreKit 2)
│   │   └── Navigation/
│   │       ├── CoordinatorConfig.swift  # chỉ giữ trạng thái điều hướng
│   │       ├── NavigationRouter.swift   # hàm public để app điều hướng
│   │       └── RouterConfig.swift       # tên route + view render
│   ├── Core/                       # dùng chung, không phụ thuộc Data/Features
│   │   ├── Networking/             # APIConfig, APIClient, Endpoint, HTTPMethod, NetworkError
│   │   ├── Storage/                # UserDefaultsStorage, KeychainStorage
│   │   ├── DesignSystem/
│   │   │   ├── Tokens/             # Colors, Fonts, Spacing, Shapes
│   │   │   ├── Adaptive/           # wrapper ds*: iOS 26 (Liquid Glass) vs iOS 16–25
│   │   │   └── Components/         # PrimaryButton, SecondaryButton, FloatingActionButton, ErrorView, LoadingView
│   │   ├── Localization/           # Language, LanguageManager, Bundle+Language, String+Localization
│   │   ├── Extensions/             # View+, String+, Date+, Color+
│   │   └── Utilities/              # AppLogger, Constants
│   ├── Data/                       # dữ liệu dùng chung cho mọi feature
│   │   ├── Models/                 # struct Codable
│   │   ├── Endpoints/              # định nghĩa API
│   │   └── Services/               # protocol + implementation, gọi APIClient
│   ├── Features/                   # mỗi màn hình/luồng một thư mục
│   │   ├── Splash/
│   │   │   ├── Screens/SplashScreen.swift       # route .splash (root), khởi chạy ViewModel global
│   │   │   ├── ViewModels/SplashViewModel.swift
│   │   │   └── Components/                      # SplashLogo, SplashTitle, SplashProgressBar
│   │   ├── Home/
│   │   │   ├── Screens/HomeScreen.swift
│   │   │   ├── ViewModels/HomeViewModel.swift
│   │   │   └── Components/PostRow.swift
│   │   ├── PostDetail/                          # Screens/, ViewModels/
│   │   └── Settings/                            # Screens/, ViewModels/
│   └── Resources/                  # Assets.xcassets, Localizable.xcstrings, <lang>.lproj/InfoPlist.strings
└── BaseAppTests/
    ├── Mocks/
    └── Features/
```

### Quy tắc thư mục

- `Core/` không dùng gì từ `Data/` hay `Features/`.
- `Data/` chỉ dùng `Core/`, không có SwiftUI.
- `Features/` dùng `Core/` và `Data/`. Các feature không gọi lẫn nhau, chuyển màn chỉ qua `NavigationRouter`.
- Mỗi feature gồm `Screens/`, `ViewModels/` (chỉ ViewModel scope Screen) và `Components/`. Thư mục nào chưa cần thì không tạo.
- ViewModel scope global đặt ở `App/ViewModels/`, không đặt trong feature.
- View con dùng ở nhiều feature thì đưa lên `Core/DesignSystem/Components/`.

## Component adaptive (iOS 26 và iOS 16–25)

App hỗ trợ iOS 16. Trên iOS 26+ component dùng Liquid Glass gốc, dưới 26 dùng fallback (Material, nền màu).

- `Core/DesignSystem/Adaptive/` là **nơi duy nhất** được dùng `#available` cho API UI. Feature chỉ dùng wrapper `ds*` và component.
- Wrapper có sẵn: `dsButtonStyle(.prominent/.standard, shape:)`, `dsGlass(_:in:)`, `DSGlassContainer`, `dsGlassID`, `dsZoomSource`/`dsZoomTransition` (iOS 18), `dsScrollEdgeEffect`, `dsTabBarMinimizeOnScroll`.
- Glass chỉ cho lớp điều khiển nổi (nút nổi, thanh nổi), không cho row, card, nền. Bar, toolbar, sheet, menu của hệ thống tự có Liquid Glass, đừng tự vẽ nền cho chúng.
- Chạy `./scripts/check-adaptive.sh` để kiểm tra ranh giới.

## Quy tắc cho coding agent

- `AGENTS.md`: tổng quan và 10 quy tắc cốt lõi, mọi agent đọc. `CLAUDE.md` chỉ import nó.
- `.claude/rules/`: `swift-style`, `swiftui-screens`, `viewmodels`, `design-system`, `tests`. Claude Code tự nạp khi sửa file khớp `paths`.
- `.claude/skills/`: `building-adaptive-components` (kèm bảng quy tắc HIG iOS 26, API theo phiên bản, fallback), `creating-feature-modules`, `reviewing-swiftui-code`.
- Service đặt tên theo dữ liệu (`PostService`, `UserService`), không theo màn hình.

## Luồng ViewModel

```
Screen ──hành động──▶ ViewModel ──▶ Service ──▶ APIClient
  ▲                      │
  └───── state ──────────┘        ViewModel ──▶ NavigationRouter
```

### Hai scope ViewModel

| Scope | Thư mục | Ai tạo | Sống bao lâu | Cách dùng |
| --- | --- | --- | --- | --- |
| Screen | `Features/<X>/ViewModels/` | Chính Screen, bằng `@StateObject` | Cùng màn hình | `viewModel.xxx` |
| Global | `App/ViewModels/` | `RootView` giữ instance (`@StateObject`), route `.splash` khởi chạy | Suốt app | `@EnvironmentObject` |

Global có sẵn: `AppStateViewModel` (đang để trống, thêm state chung khi cần) và `PurchaseViewModel` (StoreKit 2: `products`, `isPremium`, `isPurchased(_:)`, `subscriptionState`, `purchase(_:)`, `restore()`). `LanguageManager` cũng được gắn vào environment.

Luồng mở app:

```
MainApp ─▶ RootView (giữ AppStateViewModel, PurchaseViewModel, gắn environmentObject)
             └─ NavigationStack, root = RouterConfig.root = .splash
                  └─ SplashScreen ─▶ SplashViewModel.onAppear(purchase:)
                        ├─ purchase.start()             # các bước khởi động, cập nhật progress
                        └─ router.setRoot(.home)        # thay root, xoá stack
```

RootView chỉ tạo object (rẻ, không chạy gì). Việc khởi chạy thật nằm ở route `.splash`. Thêm bước khởi động mới vào mảng `steps` trong `SplashViewModel.onAppear`.

### Quy tắc khởi tạo

- Router và `RouterConfig` **không** tạo ViewModel và không truyền ViewModel vào constructor. Chỉ truyền dữ liệu thô (`post`, `id`...).
- Screen tự tạo ViewModel của nó, sau khi nhận tham số trong `init`:

```swift
// RouterConfig
case .postDetail(let post): PostDetailScreen(post: post)

// Screen có tham số
struct PostDetailScreen: View {
    @StateObject private var viewModel: PostDetailViewModel
    @EnvironmentObject private var purchase: PurchaseViewModel   // global

    init(post: Post) {
        _viewModel = StateObject(wrappedValue: PostDetailViewModel(post: post))
    }
}

// Screen không có tham số
struct HomeScreen: View {
    @StateObject private var viewModel = HomeViewModel()
}
```

### Quy tắc chung

1. Mỗi Screen có đúng một ViewModel scope Screen, `@MainActor`, kế thừa `ObservableObject`.
2. ViewModel chỉ public ra `state` (`@Published private(set)`) và các hàm hành động (`onAppear()`, `didTapRetry()`, `didSelect(_:)`).
3. Screen không chứa logic, không gọi Service/API, chỉ đọc `state` và gọi hành động.
4. ViewModel không import SwiftUI, không giữ tham chiếu tới View.
5. Service và `NavigationRouter` được truyền vào qua `init` (có giá trị mặc định) để test dùng mock.
6. Màn hình có tải dữ liệu dùng enum `idle / loading / loaded / failed`. Dữ liệu form dùng biến `@Published` riêng.
7. Chuyển màn do ViewModel gọi `NavigationRouter`. Screen không tự dùng `NavigationLink`.
8. Lỗi được bắt trong ViewModel và đổi thành thông báo cho người dùng.

## Điều hướng

| File | Vai trò |
| --- | --- |
| `RouterConfig.swift` | enum `AppRoute` (tên route) và `RouterConfig.view(for:)` (Screen render cho từng route) |
| `CoordinatorConfig.swift` | class `Coordinator` giữ `root`, `path`, `sheet`, `fullScreen`. Không gọi trực tiếp |
| `NavigationRouter.swift` | API public: `setRoot`, `push`, `pop`, `popToRoot`, `present`, `presentFullScreen`, `dismiss` |

```swift
router.push(.postDetail(post))   // đẩy màn hình
router.present(.settings)        // mở sheet
router.popToRoot()               // về màn gốc
router.setRoot(.home)            // thay màn gốc (ví dụ sau Splash, sau đăng nhập)
router.dismiss()                 // đóng sheet / full screen
```

## Thêm một feature mới

1. Tạo `BaseApp/Features/<Tên>/Screens/<Tên>Screen.swift` và `BaseApp/Features/<Tên>/ViewModels/<Tên>ViewModel.swift`. View con riêng của feature đặt trong `Components/`.
2. Nếu cần dữ liệu mới: thêm Model vào `Data/Models/`, Endpoint vào `Data/Endpoints/`, Service vào `Data/Services/`.
3. Thêm `case` vào `AppRoute` và nhánh render trong `RouterConfig.view(for:)`.
4. Chạy lại `xcodegen`.

## Đa ngôn ngữ

Hỗ trợ 25 ngôn ngữ: `en` (gốc), `fr`, `hi`, `ar_TN`, `ar_OM`, `bn`, `pt_BR`, `id`, `pt_PT`, `es`, `mr`, `te`, `ta`, `vi`, `de`, `ko`, `de_AT`, `ja`, `tr`, `it`, `nl`, `da`, `ga`, `pl`, `zu`.

| File | Vai trò |
| --- | --- |
| `Core/Localization/Language.swift` | enum `Language`: mã, `displayName` (tên bản địa), `locale`, `isRTL`, `preferred(from:)` chọn theo ngôn ngữ máy |
| `Core/Localization/LanguageManager.swift` | `LanguageManager.shared`: `current`, `setLanguage(_:)`, `resetToSystem()`. Lưu lựa chọn vào UserDefaults |
| `Core/Localization/Bundle+Language.swift` | Cho `Bundle.main` tra chuỗi theo ngôn ngữ đang chọn, đổi ngay không cần mở lại app |
| `Core/Localization/String+Localization.swift` | `"home.title".localized`, `"error.server".localized(500)` |
| `Resources/Localizable.xcstrings` | String Catalog chứa toàn bộ chuỗi |

**Quy tắc**
- Không viết cứng chữ hiển thị. Thêm key vào `Localizable.xcstrings` (đặt tên `<màn>.<ý nghĩa>`, ví dụ `settings.restore`) rồi dùng `"key".localized`, kể cả trong `Text`, `navigationTitle` và ViewModel.
- Đổi ngôn ngữ: `LanguageManager.shared.setLanguage(.ja)` (Settings đã có Picker mẫu). `RootView` tự cập nhật `locale`, hướng chữ (tiếng Ả Rập tự đổi sang phải-sang-trái) và vẽ lại UI. Vị trí điều hướng được giữ, còn ViewModel của các màn đang mở sẽ được tạo lại.
- Thêm ngôn ngữ mới: thêm `case` vào `Language` (và `displayName`), thêm ngôn ngữ trong String Catalog, tạo `Resources/<mã>.lproj/InfoPlist.strings` để XcodeGen khai báo ngôn ngữ cho project, rồi chạy lại `xcodegen`.
- Bản dịch ngoài `en` và `vi` là máy dịch, đang ở trạng thái **Needs Review** trong Xcode. Cần người bản ngữ kiểm tra trước khi phát hành.

## Đổi API

Sửa `baseURL` trong `BaseApp/Core/Networking/APIConfig.swift`. Ví dụ mẫu đang dùng `jsonplaceholder.typicode.com`.
