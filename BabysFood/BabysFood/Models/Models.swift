import Foundation

// MARK: - 宝宝月龄
struct BabyAge: Identifiable {
    let id = UUID()
    let emoji: String
    let title: String
    let ageRange: String
    let isSelected: Bool
}

// MARK: - 食材分类
struct FoodCategory: Identifiable {
    let id = UUID()
    let emoji: String
    let name: String
    let count: Int
    let color: String
}

// MARK: - 食材
struct Food: Identifiable {
    let id = UUID()
    let emoji: String
    let name: String
    let englishName: String
    let ageRequirement: String
    let tags: [FoodTag]
    let nutrition: [NutritionInfo]
    let preparationGuide: [PreparationStep]
    let warnings: String
    let isFavorite: Bool
}

// MARK: - 食材标签
struct FoodTag: Identifiable {
    let id = UUID()
    let text: String
    let textColor: String
    let backgroundColor: String
}

// MARK: - 营养信息
struct NutritionInfo: Identifiable {
    let id = UUID()
    let name: String
    let value: String
    let icon: String
    let iconColor: String
}

// MARK: - 准备步骤
struct PreparationStep: Identifiable {
    let id = UUID()
    let icon: String
    let iconColor: String
    let iconBackgroundColor: String
    let title: String
    let description: String
}

// MARK: - 食谱
struct Recipe: Identifiable {
    let id = UUID()
    let emoji: String
    let name: String
    let ageRange: String
    let preparationTime: String
    let difficulty: String
    let backgroundColor: String
    let tags: [String]
}

// MARK: - 喂养记录
struct FeedingRecord: Identifiable {
    let id = UUID()
    let time: String
    let foodEmoji: String
    let foodName: String
    let amount: String
    let reaction: FeedingReaction
}

// MARK: - 喂养反应
enum FeedingReaction: String {
    case loved = "loved"
    case neutral = "neutral"
    case disliked = "disliked"

    var emoji: String {
        switch self {
        case .loved: return "😋"
        case .neutral: return "😐"
        case .disliked: return "😖"
        }
    }

    var color: String {
        switch self {
        case .loved: return "#4D9B6A"
        case .neutral: return "#D4A64A"
        case .disliked: return "#D08068"
        }
    }
}

// MARK: - 每日摘要
struct DailySummary: Identifiable {
    let id = UUID()
    let icon: String
    let iconColor: String
    let title: String
    let value: String
}

// MARK: - 周进度
struct WeekDay: Identifiable {
    let id = UUID()
    let dayName: String
    let isCompleted: Bool
    let isToday: Bool
}

// MARK: - 筛选标签
struct FilterTag: Identifiable {
    let id = UUID()
    let text: String
    let isSelected: Bool
}
