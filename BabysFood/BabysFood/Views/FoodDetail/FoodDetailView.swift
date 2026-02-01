import SwiftUI

struct FoodDetailView: View {
    let food: Food
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.bgPrimary.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: Spacing.xl) {
                    // Navigation Bar
                    FoodDetailNavBar(isFavorite: food.isFavorite, onBack: { dismiss() })

                    // Food Hero
                    FoodHeroView(food: food)

                    // Nutrition Section
                    NutritionSection(nutrition: food.nutrition)

                    // Preparation Guide Section
                    PreparationGuideSection(steps: food.preparationGuide)

                    // Warning Section
                    WarningSection(warning: food.warnings)

                    // Action Button
                    ActionButton(title: "查看相关食谱", icon: "fork.knife")
                }
                .padding(.horizontal, Spacing.xxl)
                .padding(.bottom, Spacing.xxxl)
            }
        }
        .navigationBarHidden(true)
    }
}

// MARK: - Navigation Bar
struct FoodDetailNavBar: View {
    let isFavorite: Bool
    let onBack: () -> Void

    var body: some View {
        HStack {
            Button(action: onBack) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 20))
                    .foregroundColor(.textPrimary)
                    .frame(width: 36, height: 36)
                    .background(Color.bgSurface)
                    .clipShape(Circle())
                    .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
            }

            Spacer()

            Text("食材详情")
                .font(.pingFang(17, weight: .semibold))
                .foregroundColor(.textPrimary)

            Spacer()

            Button(action: {}) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .font(.system(size: 20))
                    .foregroundColor(isFavorite ? .statusNegative : .textPrimary)
                    .frame(width: 36, height: 36)
                    .background(Color.bgSurface)
                    .clipShape(Circle())
                    .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
            }
        }
    }
}

// MARK: - Food Hero View
struct FoodHeroView: View {
    let food: Food

    var body: some View {
        VStack(spacing: Spacing.md) {
            // Food Image
            ZStack {
                Color(hex: "#FFE0B2")
                Text(food.emoji)
                    .font(.system(size: 56))
            }
            .frame(width: 120, height: 120)
            .cornerRadius(CornerRadius.xl)
            .shadow(color: .shadowSubtle, radius: 16, x: 0, y: 4)

            // Food Name
            Text(food.name)
                .font(.pingFang(24, weight: .bold))
                .foregroundColor(.textPrimary)

            // English Name
            Text(food.englishName)
                .font(.pingFang(14))
                .foregroundColor(.textTertiary)

            // Tags
            HStack(spacing: Spacing.sm) {
                ForEach(food.tags) { tag in
                    Text(tag.text)
                        .font(.pingFang(12, weight: .semibold))
                        .foregroundColor(Color(hex: tag.textColor))
                        .padding(.horizontal, Spacing.md)
                        .padding(.vertical, Spacing.sm)
                        .background(Color(hex: tag.backgroundColor))
                        .cornerRadius(CornerRadius.full)
                }
            }
        }
        .padding(.vertical, Spacing.lg)
    }
}

// MARK: - Nutrition Section
struct NutritionSection: View {
    let nutrition: [NutritionInfo]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("营养成分（每100g）")
                .font(.pingFang(16, weight: .semibold))
                .foregroundColor(.textPrimary)

            HStack(spacing: Spacing.sm) {
                ForEach(nutrition) { info in
                    NutritionCard(info: info)
                }
            }
        }
    }
}

// MARK: - Nutrition Card
struct NutritionCard: View {
    let info: NutritionInfo

    var body: some View {
        VStack(spacing: Spacing.xs) {
            Image(systemName: info.icon)
                .font(.system(size: 20))
                .foregroundColor(Color(hex: info.iconColor))

            Text(info.value)
                .font(.pingFang(16, weight: .semibold))
                .foregroundColor(.textPrimary)

            Text(info.name)
                .font(.pingFang(11))
                .foregroundColor(.textTertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.md)
        .background(Color.bgSurface)
        .cornerRadius(CornerRadius.lg)
        .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
    }
}

// MARK: - Preparation Guide Section
struct PreparationGuideSection: View {
    let steps: [PreparationStep]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("添加指南")
                .font(.pingFang(16, weight: .semibold))
                .foregroundColor(.textPrimary)

            VStack(spacing: Spacing.md) {
                ForEach(steps) { step in
                    PreparationRow(step: step)
                }
            }
            .padding(Spacing.lg)
            .background(Color.bgSurface)
            .cornerRadius(CornerRadius.lg)
            .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
        }
    }
}

// MARK: - Preparation Row
struct PreparationRow: View {
    let step: PreparationStep

    var body: some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: step.icon)
                .font(.system(size: 16))
                .foregroundColor(Color(hex: step.iconColor))
                .frame(width: 32, height: 32)
                .background(Color(hex: step.iconBackgroundColor))
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(step.title)
                    .font(.pingFang(13))
                    .foregroundColor(.textSecondary)

                Text(step.description)
                    .font(.pingFang(15, weight: .medium))
                    .foregroundColor(.textPrimary)
            }

            Spacer()
        }
    }
}

// MARK: - Warning Section
struct WarningSection: View {
    let warning: String

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("注意事项")
                .font(.pingFang(16, weight: .semibold))
                .foregroundColor(.textPrimary)

            HStack(alignment: .top, spacing: Spacing.md) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.system(size: 20))
                    .foregroundColor(.statusWarning)

                Text(warning)
                    .font(.pingFang(13))
                    .foregroundColor(.textSecondary)
                    .lineSpacing(4)
            }
            .padding(Spacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(hex: "#FFF8E1"))
            .cornerRadius(CornerRadius.lg)
            .overlay(
                RoundedRectangle(cornerRadius: CornerRadius.lg)
                    .stroke(Color(hex: "#FFE082"), lineWidth: 1)
            )
        }
    }
}

// MARK: - Action Button
struct ActionButton: View {
    let title: String
    let icon: String

    var body: some View {
        Button(action: {}) {
            HStack(spacing: Spacing.sm) {
                Image(systemName: icon)
                    .font(.system(size: 20))

                Text(title)
                    .font(.pingFang(16, weight: .semibold))
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(Color.accentPrimary)
            .cornerRadius(CornerRadius.md)
            .shadow(color: Color.accentPrimary.opacity(0.25), radius: 12, x: 0, y: 4)
        }
    }
}

#Preview {
    FoodDetailView(food: MockData.carrotFood)
}
