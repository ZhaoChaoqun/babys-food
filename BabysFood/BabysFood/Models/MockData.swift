import Foundation

// MARK: - Mock Data
struct MockData {

    // MARK: - 宝宝月龄数据
    static let babyAges: [BabyAge] = [
        BabyAge(emoji: "👶", title: "初期", ageRange: "4-6月", isSelected: false),
        BabyAge(emoji: "🍼", title: "中期", ageRange: "6-8月", isSelected: true),
        BabyAge(emoji: "🥄", title: "后期", ageRange: "8-12月", isSelected: false)
    ]

    // MARK: - 食材分类数据
    static let foodCategories: [FoodCategory] = [
        FoodCategory(emoji: "🥬", name: "蔬菜", count: 24, color: "#E8F5E9"),
        FoodCategory(emoji: "🍎", name: "水果", count: 18, color: "#FFEBEE"),
        FoodCategory(emoji: "🥩", name: "肉类", count: 12, color: "#FBE9E7"),
        FoodCategory(emoji: "🐟", name: "海鲜", count: 8, color: "#E3F2FD")
    ]

    // MARK: - 推荐食谱数据
    static let recommendedRecipes: [Recipe] = [
        Recipe(
            emoji: "🥕",
            name: "胡萝卜泥",
            ageRange: "6月+",
            preparationTime: "15分钟",
            difficulty: "简单",
            backgroundColor: "#FFE0B2",
            tags: ["维生素A", "护眼"]
        ),
        Recipe(
            emoji: "🥦",
            name: "西兰花泥",
            ageRange: "6月+",
            preparationTime: "10分钟",
            difficulty: "简单",
            backgroundColor: "#E8F5E9",
            tags: ["高纤维", "维C"]
        )
    ]

    // MARK: - 食材详情数据
    static let carrotFood = Food(
        emoji: "🥕",
        name: "胡萝卜",
        englishName: "Carrot",
        ageRequirement: "6月+ 可食",
        tags: [
            FoodTag(text: "6月+ 可食", textColor: "#3D8A5A", backgroundColor: "#C8F0D8"),
            FoodTag(text: "高维A", textColor: "#D89575", backgroundColor: "#FFF3E0"),
            FoodTag(text: "护眼", textColor: "#1976D2", backgroundColor: "#E3F2FD")
        ],
        nutrition: [
            NutritionInfo(name: "维生素A", value: "835μg", icon: "eye", iconColor: "#F5A623"),
            NutritionInfo(name: "纤维素", value: "2.8g", icon: "leaf", iconColor: "#4D9B6A"),
            NutritionInfo(name: "碳水", value: "9.6g", icon: "bolt", iconColor: "#D4A64A")
        ],
        preparationGuide: [
            PreparationStep(icon: "clock", iconColor: "#FFFFFF", iconBackgroundColor: "#3D8A5A", title: "建议月龄", description: "6个月以上"),
            PreparationStep(icon: "flame", iconColor: "#FFFFFF", iconBackgroundColor: "#F5A623", title: "烹饪方式", description: "蒸煮后打成泥"),
            PreparationStep(icon: "scalemass", iconColor: "#FFFFFF", iconBackgroundColor: "#1976D2", title: "每次用量", description: "10-30克")
        ],
        warnings: "首次添加时少量尝试，观察是否有过敏反应。胡萝卜含糖量较高，不宜过量食用。",
        isFavorite: true
    )

    // MARK: - 喂养记录数据
    static let feedingRecords: [FeedingRecord] = [
        FeedingRecord(time: "08:30", foodEmoji: "🥕", foodName: "胡萝卜泥", amount: "30g", reaction: .loved),
        FeedingRecord(time: "12:00", foodEmoji: "🥦", foodName: "西兰花泥", amount: "25g", reaction: .neutral),
        FeedingRecord(time: "18:00", foodEmoji: "🍌", foodName: "香蕉泥", amount: "20g", reaction: .loved)
    ]

    // MARK: - 每日摘要数据
    static let dailySummary: [DailySummary] = [
        DailySummary(icon: "fork.knife", iconColor: "#3D8A5A", title: "今日餐次", value: "3次"),
        DailySummary(icon: "leaf", iconColor: "#4D9B6A", title: "食材种类", value: "5种"),
        DailySummary(icon: "drop", iconColor: "#1976D2", title: "饮水量", value: "150ml")
    ]

    // MARK: - 周进度数据
    static let weekDays: [WeekDay] = [
        WeekDay(dayName: "一", isCompleted: true, isToday: false),
        WeekDay(dayName: "二", isCompleted: true, isToday: false),
        WeekDay(dayName: "三", isCompleted: true, isToday: false),
        WeekDay(dayName: "四", isCompleted: false, isToday: true),
        WeekDay(dayName: "五", isCompleted: false, isToday: false),
        WeekDay(dayName: "六", isCompleted: false, isToday: false),
        WeekDay(dayName: "日", isCompleted: false, isToday: false)
    ]

    // MARK: - 食谱筛选标签
    static let filterTags: [FilterTag] = [
        FilterTag(text: "全部", isSelected: true),
        FilterTag(text: "6-8月", isSelected: false),
        FilterTag(text: "8-10月", isSelected: false),
        FilterTag(text: "10-12月", isSelected: false)
    ]

    // MARK: - 食谱列表数据
    static let recipes: [Recipe] = [
        Recipe(emoji: "🥕", name: "胡萝卜泥", ageRange: "6月+", preparationTime: "15分钟", difficulty: "简单", backgroundColor: "#FFE0B2", tags: ["维生素A"]),
        Recipe(emoji: "🥦", name: "西兰花泥", ageRange: "6月+", preparationTime: "10分钟", difficulty: "简单", backgroundColor: "#E8F5E9", tags: ["高纤维"]),
        Recipe(emoji: "🍌", name: "香蕉泥", ageRange: "6月+", preparationTime: "5分钟", difficulty: "简单", backgroundColor: "#FFF9C4", tags: ["易消化"]),
        Recipe(emoji: "🍠", name: "红薯泥", ageRange: "6月+", preparationTime: "20分钟", difficulty: "简单", backgroundColor: "#FFCCBC", tags: ["高纤维"])
    ]
}
