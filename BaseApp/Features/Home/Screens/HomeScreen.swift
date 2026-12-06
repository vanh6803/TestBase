import SwiftUI

struct HomeScreen: View {
    // Screen-scope: Screen tự tạo ViewModel, không nhận từ bên ngoài.
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        content
            .navigationTitle("home.title".localized)
            .toolbar {
                Button {
                    viewModel.didTapSettings()
                } label: {
                    Image(systemName: "gearshape")
                }
            }
            .task { await viewModel.onAppear() }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            LoadingView()
        case .failed(let message):
            ErrorView(message: message) {
                Task { await viewModel.didTapRetry() }
            }
        case .loaded(let posts):
            List(posts) { post in
                Button {
                    viewModel.didSelect(post)
                } label: {
                    PostRow(post: post)
                }
                .buttonStyle(.plain)
            }
            .refreshable { await viewModel.didPullToRefresh() }
        }
    }
}

#Preview {
    NavigationStack {
        HomeScreen()
    }
}
