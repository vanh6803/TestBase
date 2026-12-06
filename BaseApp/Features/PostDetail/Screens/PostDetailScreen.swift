import SwiftUI

struct PostDetailScreen: View {
    @StateObject private var viewModel: PostDetailViewModel

    /// Constructor chỉ nhận dữ liệu thô. ViewModel được tạo bên trong,
    /// `StateObject` giữ nó qua các lần SwiftUI dựng lại view.
    init(post: Post) {
        _viewModel = StateObject(wrappedValue: PostDetailViewModel(post: post))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.md) {
                Text(viewModel.post.title)
                    .font(AppFont.title)
                Text(viewModel.post.body)
                    .font(AppFont.body)
                    .foregroundStyle(AppColor.textSecondary)
                PrimaryButton(title: "detail.back_home".localized) {
                    viewModel.didTapBackToHome()
                }
                .padding(.top, Spacing.lg)
            }
            .padding(Spacing.md)
        }
        .navigationTitle("detail.title".localized)
        .navigationBarTitleDisplayMode(.inline)
    }
}
