import SwiftUI

struct HomeView: View {
    @State private var searchText = ""

    var body: some View {
        ZStack {
            Color.bgPrimary.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: Spacing.xl) {
                    // Header
                    HeaderView()

                    // Search Bar
                    SearchBarView(searchText: $searchText, placeholder: "搜索食材、食谱...")

                    // Age Section
                    AgeSectionView()

                    // Food Categories Section
                    FoodCategoriesSection()

                    // Recommended Recipes Section
                    RecommendedRecipesSection()
                }
                .padding(.horizontal, Spacing.xxl)
                .padding(.bottom, 100) // Space for tab bar
            }
        }
    }
}

// MARK: - Header View
struct HeaderView: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text("早上好 👋")
                    .font(.pingFang(14))
                    .foregroundColor(.textSecondary)

                Text("小宝贝的辅食之旅")
                    .font(.pingFang(22, weight: .semibold))
                    .foregroundColor(.textPrimary)
            }

            Spacer()

            HStack(spacing: Spacing.md) {
                // Notification Button
                Button(action: {}) {
                    Image(systemName: "bell")
                        .font(.system(size: 20))
                        .foregroundColor(.textPrimary)
                        .frame(width: 44, height: 44)
                        .background(Color.bgSurface)
                        .clipShape(Circle())
                        .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
                }

                // Avatar Button
                Button(action: {}) {
                    Text("宝")
                        .font(.pingFang(16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color.accentWarm)
                        .clipShape(Circle())
                }
            }
        }
        .padding(.top, Spacing.lg)
    }
}

// MARK: - Search Bar View
struct SearchBarView: View {
    @Binding var searchText: String
    let placeholder: String

    var body: some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 18))
                .foregroundColor(.textTertiary)

            TextField(placeholder, text: $searchText)
                .font(.pingFang(15))
                .foregroundColor(.textPrimary)
        }
        .padding(.horizontal, Spacing.lg)
        .frame(height: 48)
        .background(Color.bgSurface)
        .cornerRadius(CornerRadius.md)
        .overlay(
            RoundedRectangle(cornerRadius: CornerRadius.md)
                .stroke(Color.borderSubtle, lineWidth: 1)
        )
    }
}

// MARK: - Age Section View
struct AgeSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack {
                Text("宝宝月龄")
                    .font(.pingFang(18, weight: .semibold))
                    .foregroundColor(.textPrimary)

                Spacer()

                // Age Badge
                HStack(spacing: Spacing.xs) {
                    Image(systemName: "calendar")
                        .font(.system(size: 12))
                    Text("8个月")
                        .font(.pingFang(12, weight: .medium))
                }
                .foregroundColor(.accentPrimary)
                .padding(.horizontal, Spacing.md)
                .padding(.vertical, Spacing.sm)
                .background(Color.accentLight)
                .cornerRadius(CornerRadius.full)
            }

            HStack(spacing: Spacing.sm) {
                ForEach(MockData.babyAges) { age in
                    AgeCard(age: age)
                }
            }
        }
    }
}

// MARK: - Age Card
struct AgeCard: View {
    let age: BabyAge

    var body: some View {
        VStack(spacing: Spacing.sm) {
            Text(age.emoji)
                .font(.system(size: 24))

            Text(age.title)
                .font(.pingFang(13, weight: .medium))
                .foregroundColor(age.isSelected ? .white : .textPrimary)

            Text(age.ageRange)
                .font(.pingFang(11))
                .foregroundColor(age.isSelected ? .white.opacity(0.8) : .textTertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.md)
        .background(age.isSelected ? Color.accentPrimary : Color.bgSurface)
        .cornerRadius(CornerRadius.lg)
        .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
    }
}

// MARK: - Food Categories Section
struct FoodCategoriesSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack {
                Text("食材分类")
                    .font(.pingFang(18, weight: .semibold))
                    .foregroundColor(.textPrimary)

                Spacer()

                Button(action: {}) {
                    Text("查看全部")
                        .font(.pingFang(13, weight: .medium))
                        .foregroundColor(.accentPrimary)
                }
            }

            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: Spacing.md),
                GridItem(.flexible(), spacing: Spacing.md)
            ], spacing: Spacing.md) {
                ForEach(MockData.foodCategories) { category in
                    FoodCategoryCard(category: category)
                }
            }
        }
    }
}

// MARK: - Food Category Card
struct FoodCategoryCard: View {
    let category: FoodCategory

    var body: some View {
        VStack(spacing: Spacing.sm) {
            Text(category.emoji)
                .font(.system(size: 32))

            Text(category.name)
                .font(.pingFang(14, weight: .medium))
                .foregroundColor(.textPrimary)

            Text("\(category.count)种")
                .font(.pingFang(11))
                .foregroundColor(.textTertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.lg)
        .background(Color.bgSurface)
        .cornerRadius(CornerRadius.lg)
        .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
    }
}

// MARK: - Recommended Recipes Section
struct RecommendedRecipesSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack {
                Text("推荐食谱")
                    .font(.pingFang(18, weight: .semibold))
                    .foregroundColor(.textPrimary)

                Spacer()

                Button(action: {}) {
                    Text("更多")
                        .font(.pingFang(13, weight: .medium))
                        .foregroundColor(.accentPrimary)
                }
            }

            VStack(spacing: Spacing.md) {
                ForEach(MockData.recommendedRecipes) { recipe in
                    RecipeCard(recipe: recipe)
                }
            }
        }
    }
}

// MARK: - Recipe Card
struct RecipeCard: View {
    let recipe: Recipe

    var body: some View {
        HStack(spacing: Spacing.md) {
            // Recipe Image
            ZStack {
                Color(hex: recipe.backgroundColor)
                Text(recipe.emoji)
                    .font(.system(size: 32))
            }
            .frame(width: 72, height: 72)
            .cornerRadius(CornerRadius.md)

            // Recipe Info
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text(recipe.name)
                    .font(.pingFang(16, weight: .semibold))
                    .foregroundColor(.textPrimary)

                HStack(spacing: Spacing.sm) {
                    Text(recipe.ageRange)
                        .font(.pingFang(12))
                        .foregroundColor(.textSecondary)

                    Text("•")
                        .foregroundColor(.textTertiary)

                    Text(recipe.preparationTime)
                        .font(.pingFang(12))
                        .foregroundColor(.textSecondary)
                }

                HStack(spacing: Spacing.xs) {
                    ForEach(recipe.tags, id: \.self) { tag in
                        Text(tag)
                            .font(.pingFang(10))
                            .foregroundColor(.accentPrimary)
                            .padding(.horizontal, Spacing.sm)
                            .padding(.vertical, 2)
                            .background(Color.accentLight)
                            .cornerRadius(CornerRadius.sm)
                    }
                }
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 16))
                .foregroundColor(.textTertiary)
        }
        .padding(Spacing.md)
        .background(Color.bgSurface)
        .cornerRadius(CornerRadius.lg)
        .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
    }
}

#Preview {
    HomeView()
}
