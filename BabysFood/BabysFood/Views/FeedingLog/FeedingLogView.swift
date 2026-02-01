import SwiftUI

struct FeedingLogView: View {
    var body: some View {
        ZStack {
            Color.bgPrimary.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: Spacing.xl) {
                    // Header
                    FeedingLogHeader()

                    // Daily Summary Section
                    DailySummarySection()

                    // Timeline Section
                    TimelineSection()

                    // Week Progress Section
                    WeekProgressSection()
                }
                .padding(.horizontal, Spacing.xxl)
                .padding(.bottom, 100) // Space for tab bar
            }
        }
    }
}

// MARK: - Feeding Log Header
struct FeedingLogHeader: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text("喂养记录")
                    .font(.pingFang(22, weight: .semibold))
                    .foregroundColor(.textPrimary)

                Text("2024年1月15日")
                    .font(.pingFang(13))
                    .foregroundColor(.textSecondary)
            }

            Spacer()

            Button(action: {}) {
                Image(systemName: "plus")
                    .font(.system(size: 22))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.accentPrimary)
                    .clipShape(Circle())
                    .shadow(color: Color.accentPrimary.opacity(0.25), radius: 8, x: 0, y: 2)
            }
        }
        .padding(.top, Spacing.md)
    }
}

// MARK: - Daily Summary Section
struct DailySummarySection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("今日摘要")
                .font(.pingFang(16, weight: .semibold))
                .foregroundColor(.textPrimary)

            HStack(spacing: Spacing.sm) {
                ForEach(MockData.dailySummary) { summary in
                    SummaryCard(summary: summary)
                }
            }
        }
    }
}

// MARK: - Summary Card
struct SummaryCard: View {
    let summary: DailySummary

    var body: some View {
        VStack(spacing: Spacing.sm) {
            Image(systemName: summary.icon)
                .font(.system(size: 20))
                .foregroundColor(Color(hex: summary.iconColor))

            Text(summary.value)
                .font(.pingFang(18, weight: .semibold))
                .foregroundColor(.textPrimary)

            Text(summary.title)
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

// MARK: - Timeline Section
struct TimelineSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("喂养时间线")
                .font(.pingFang(16, weight: .semibold))
                .foregroundColor(.textPrimary)

            VStack(spacing: 0) {
                ForEach(Array(MockData.feedingRecords.enumerated()), id: \.element.id) { index, record in
                    TimelineRow(record: record, isLast: index == MockData.feedingRecords.count - 1)
                }
            }
            .background(Color.bgSurface)
            .cornerRadius(CornerRadius.lg)
            .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
        }
    }
}

// MARK: - Timeline Row
struct TimelineRow: View {
    let record: FeedingRecord
    let isLast: Bool

    var body: some View {
        HStack(spacing: Spacing.md) {
            // Time
            Text(record.time)
                .font(.pingFang(14, weight: .medium))
                .foregroundColor(.textSecondary)
                .frame(width: 50, alignment: .leading)

            // Food Info
            HStack(spacing: Spacing.sm) {
                Text(record.foodEmoji)
                    .font(.system(size: 24))

                VStack(alignment: .leading, spacing: 2) {
                    Text(record.foodName)
                        .font(.pingFang(15, weight: .medium))
                        .foregroundColor(.textPrimary)

                    Text(record.amount)
                        .font(.pingFang(12))
                        .foregroundColor(.textTertiary)
                }
            }

            Spacer()

            // Reaction
            Text(record.reaction.emoji)
                .font(.system(size: 20))
        }
        .padding(.horizontal, Spacing.lg)
        .padding(.vertical, Spacing.md)
        .overlay(
            Group {
                if !isLast {
                    Divider()
                        .frame(height: 1)
                        .background(Color.borderSubtle)
                        .padding(.leading, Spacing.lg)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                }
            }
        )
    }
}

// MARK: - Week Progress Section
struct WeekProgressSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack {
                Text("本周进度")
                    .font(.pingFang(16, weight: .semibold))
                    .foregroundColor(.textPrimary)

                Spacer()

                HStack(spacing: Spacing.xs) {
                    Text("3/7")
                        .font(.pingFang(14, weight: .semibold))
                        .foregroundColor(.accentPrimary)

                    Text("天")
                        .font(.pingFang(12))
                        .foregroundColor(.textTertiary)
                }
            }

            HStack(spacing: 0) {
                ForEach(MockData.weekDays) { day in
                    WeekDayView(day: day)
                }
            }
            .padding(.vertical, Spacing.xl)
            .padding(.horizontal, Spacing.lg)
            .background(Color.bgSurface)
            .cornerRadius(CornerRadius.lg)
            .shadow(color: .shadowSubtle, radius: 8, x: 0, y: 2)
        }
    }
}

// MARK: - Week Day View
struct WeekDayView: View {
    let day: WeekDay

    var body: some View {
        VStack(spacing: Spacing.sm) {
            ZStack {
                Circle()
                    .fill(day.isCompleted ? Color.accentPrimary : (day.isToday ? Color.accentLight : Color.bgMuted))
                    .frame(width: 32, height: 32)

                if day.isCompleted {
                    Image(systemName: "checkmark")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
            }

            Text(day.dayName)
                .font(.pingFang(12))
                .foregroundColor(day.isToday ? .accentPrimary : .textTertiary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    FeedingLogView()
}
