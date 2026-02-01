import SwiftUI

struct RecipesView: View {
    @State private var searchText = ""
    @State private var selectedFilter = "全部"

    var body: some View {
        ZStack {
            Color.bgPrimary.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: Spacing.lg) {
                    // Header
                    RecipesHeader()

                    // Search Bar
                    SearchBarView(searchText: $searchText, placeholder: "搜索食谱...")

                    // Filter Tags
                    FilterTagsView(selectedFilter: $selectedFilter)

                    // Recipe Grid
                    RecipeGridView()
                }
                .padding(.horizontal, Spacing.xxl)
                .padding(.bottom, 100) // Space for tab bar
            }
        }
    }
}

// MARK: - Recipes Header
struct RecipesHeader: View {
    var body: some View {
        HStack {
            Text("食谱大全")
                .font(.pingFang(22, weight: .semibold))
                .foregroundColor(.textPrimary)

            Spacer()

            Button(action: {}) {
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 20))
                    .foregroundColor(.textPrimary)
                    .frame(width: 44, height: 44)
                    .background(Color.bgSurface)
                    .clipShape(Circle())
                    .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
            }
        }
        .padding(.top, Spacing.md)
    }
}

// MARK: - Filter Tags View
struct FilterTagsView: View {
    @Binding var selectedFilter: String

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.sm) {
                ForEach(MockData.filterTags) { tag in
                    FilterTagButton(tag: tag, isSelected: selectedFilter == tag.text) {
                        selectedFilter = tag.text
                    }
                }
            }
        }
    }
}

// MARK: - Filter Tag Button
struct FilterTagButton: View {
    let tag: FilterTag
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(tag.text)
                .font(.pingFang(13, weight: isSelected ? .semibold : .medium))
                .foregroundColor(isSelected ? .white : .textSecondary)
                .padding(.horizontal, Spacing.md)
                .padding(.vertical, Spacing.sm)
                .background(isSelected ? Color.accentPrimary : Color.bgSurface)
                .cornerRadius(CornerRadius.full)
                .overlay(
                    Group {
                        if !isSelected {
                            RoundedRectangle(cornerRadius: CornerRadius.full)
                                .stroke(Color.borderSubtle, lineWidth: 1)
                        }
                    }
                )
        }
    }
}

// MARK: - Recipe Grid View
struct RecipeGridView: View {
    let columns = [
        GridItem(.flexible(), spacing: Spacing.md),
        GridItem(.flexible(), spacing: Spacing.md)
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: Spacing.md) {
            ForEach(MockData.recipes) { recipe in
                RecipeGridCard(recipe: recipe)
            }
        }
    }
}

// MARK: - Recipe Grid Card
struct RecipeGridCard: View {
    let recipe: Recipe

    var body: some View {
        VStack(spacing: 0) {
            // Recipe Image
            ZStack {
                Color(hex: recipe.backgroundColor)
                Text(recipe.emoji)
                    .font(.system(size: 40))
            }
            .frame(height: 100)

            // Recipe Info
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text(recipe.name)
                    .font(.pingFang(15, weight: .semibold))
                    .foregroundColor(.textPrimary)

                HStack(spacing: Spacing.xs) {
                    Image(systemName: "clock")
                        .font(.system(size: 10))
                        .foregroundColor(.textTertiary)

                    Text(recipe.preparationTime)
                        .font(.pingFang(11))
                        .foregroundColor(.textTertiary)

                    Spacer()

                    Text(recipe.ageRange)
                        .font(.pingFang(10))
                        .foregroundColor(.accentPrimary)
                        .padding(.horizontal, Spacing.sm)
                        .padding(.vertical, 2)
                        .background(Color.accentLight)
                        .cornerRadius(CornerRadius.sm)
                }
            }
            .padding(Spacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.bgSurface)
        }
        .cornerRadius(CornerRadius.lg)
        .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
    }
}

#Preview {
    RecipesView()
}
