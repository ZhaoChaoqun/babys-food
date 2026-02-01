import SwiftUI

enum TabItem: Int, CaseIterable {
    case home = 0
    case foods
    case log
    case recipes
    case profile

    var title: String {
        switch self {
        case .home: return "首页"
        case .foods: return "食材"
        case .log: return "记录"
        case .recipes: return "食谱"
        case .profile: return "我的"
        }
    }

    var icon: String {
        switch self {
        case .home: return "house"
        case .foods: return "fork.knife"
        case .log: return "calendar"
        case .recipes: return "book"
        case .profile: return "person"
        }
    }
}

struct MainTabView: View {
    @State private var selectedTab: TabItem = .home

    var body: some View {
        ZStack(alignment: .bottom) {
            // Content
            TabView(selection: $selectedTab) {
                HomeView()
                    .tag(TabItem.home)

                FoodsListView()
                    .tag(TabItem.foods)

                FeedingLogView()
                    .tag(TabItem.log)

                RecipesView()
                    .tag(TabItem.recipes)

                ProfileView()
                    .tag(TabItem.profile)
            }

            // Custom Tab Bar
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}

// MARK: - Custom Tab Bar
struct CustomTabBar: View {
    @Binding var selectedTab: TabItem

    var body: some View {
        HStack {
            ForEach(TabItem.allCases, id: \.rawValue) { tab in
                TabBarButton(tab: tab, isSelected: selectedTab == tab) {
                    selectedTab = tab
                }
            }
        }
        .padding(.horizontal, Spacing.xxl)
        .padding(.top, Spacing.md)
        .padding(.bottom, 34) // Safe area
        .background(
            Color.bgSurface
                .shadow(color: .shadowSubtle, radius: 12, x: 0, y: -2)
        )
    }
}

// MARK: - Tab Bar Button
struct TabBarButton: View {
    let tab: TabItem
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: Spacing.xs) {
                Image(systemName: tab.icon)
                    .font(.system(size: 22))
                    .foregroundColor(isSelected ? .accentPrimary : .tabInactive)

                Text(tab.title)
                    .font(.pingFang(10, weight: isSelected ? .semibold : .medium))
                    .foregroundColor(isSelected ? .accentPrimary : .tabInactive)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

// MARK: - Placeholder Views
struct FoodsListView: View {
    var body: some View {
        ZStack {
            Color.bgPrimary.ignoresSafeArea()
            Text("食材列表")
                .font(.pingFang(20, weight: .semibold))
                .foregroundColor(.textPrimary)
        }
    }
}

struct ProfileView: View {
    var body: some View {
        ZStack {
            Color.bgPrimary.ignoresSafeArea()
            Text("我的")
                .font(.pingFang(20, weight: .semibold))
                .foregroundColor(.textPrimary)
        }
    }
}

#Preview {
    MainTabView()
}
