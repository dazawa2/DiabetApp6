import SwiftUI

// MARK: - Filter Model

struct NutritionFilter: Equatable {
    var maxCarbs: Double = 100
    var maxCalories: Double = 500
    var minProtein: Double = 0
    var maxGI: Double = 100

    var isActive: Bool {
        maxCarbs < 100 || maxCalories < 500 || minProtein > 0 || maxGI < 100
    }

    func matches(_ product: Product) -> Bool {
        product.nutrition.carbs <= maxCarbs &&
        Double(product.nutrition.calories) <= maxCalories &&
        product.nutrition.protein >= minProtein &&
        Double(product.gi) <= maxGI
    }
}

// MARK: - Filter Sheet

struct NutritionFilterView: View {
    @Binding var filter: NutritionFilter
    @Environment(\.dismiss) private var dismiss

    @State private var localFilter: NutritionFilter

    init(filter: Binding<NutritionFilter>) {
        self._filter = filter
        self._localFilter = State(initialValue: filter.wrappedValue)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 20) {
                        sliderCard(
                            title: "Углеводы",
                            subtitle: "макс.",
                            icon: "drop.fill",
                            iconColor: Theme.purple,
                            value: $localFilter.maxCarbs,
                            range: 0...100,
                            unit: "г",
                            displayValue: localFilter.maxCarbs >= 100 ? "Любые" : "\(Int(localFilter.maxCarbs)) г"
                        )
                        sliderCard(
                            title: "Калории",
                            subtitle: "макс.",
                            icon: "flame.fill",
                            iconColor: Theme.red,
                            value: $localFilter.maxCalories,
                            range: 0...500,
                            unit: "ккал",
                            displayValue: localFilter.maxCalories >= 500 ? "Любые" : "\(Int(localFilter.maxCalories)) ккал"
                        )
                        sliderCard(
                            title: "Белок",
                            subtitle: "мин.",
                            icon: "bolt.fill",
                            iconColor: Theme.blue,
                            value: $localFilter.minProtein,
                            range: 0...35,
                            unit: "г",
                            displayValue: localFilter.minProtein <= 0 ? "Любой" : "от \(Int(localFilter.minProtein)) г"
                        )
                        sliderCard(
                            title: "Гликемич. индекс",
                            subtitle: "макс.",
                            icon: "chart.line.uptrend.xyaxis",
                            iconColor: Theme.green,
                            value: $localFilter.maxGI,
                            range: 0...100,
                            unit: "",
                            displayValue: localFilter.maxGI >= 100 ? "Любой" : "ГИ ≤ \(Int(localFilter.maxGI))"
                        )
                        quickPresets
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                }
            }
            .navigationTitle("Фильтр питания")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Сброс") { localFilter = NutritionFilter() }
                        .foregroundStyle(Theme.textSecondary)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Применить") {
                        filter = localFilter
                        dismiss()
                    }
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(Theme.blue)
                }
            }
        }
    }

    // MARK: - Slider Card

    private func sliderCard(
        title: String,
        subtitle: String,
        icon: String,
        iconColor: Color,
        value: Binding<Double>,
        range: ClosedRange<Double>,
        unit: String,
        displayValue: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                RoundedRectangle(cornerRadius: 10)
                    .fill(iconColor.opacity(0.12))
                    .frame(width: 40, height: 40)
                    .overlay(
                        Image(systemName: icon)
                            .font(.system(size: 16))
                            .foregroundStyle(iconColor)
                    )
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Theme.textPrimary)
                    Text(subtitle)
                        .font(.system(size: 13))
                        .foregroundStyle(Theme.textSecondary)
                }
                Spacer()
                Text(displayValue)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(iconColor)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(iconColor.opacity(0.1))
                    .clipShape(Capsule())
            }
            Slider(value: value, in: range, step: 1)
                .tint(iconColor)
            HStack {
                Text("\(Int(range.lowerBound))\(unit.isEmpty ? "" : " \(unit)")")
                    .font(.system(size: 11))
                    .foregroundStyle(Theme.textSecondary)
                Spacer()
                Text("\(Int(range.upperBound))\(unit.isEmpty ? "" : " \(unit)")")
                    .font(.system(size: 11))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
        .overlay(
            RoundedRectangle(cornerRadius: Theme.cardRadius)
                .stroke(Theme.border, lineWidth: 1)
        )
    }

    // MARK: - Quick Presets

    private var quickPresets: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Быстрые пресеты")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(Theme.textPrimary)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                PresetButton(
                    title: "Низко-углев.",
                    subtitle: "< 5г углеводов",
                    icon: "leaf.fill",
                    color: Theme.green
                ) {
                    localFilter.maxCarbs = 5
                }
                PresetButton(
                    title: "Диабет-friendly",
                    subtitle: "ГИ ≤ 35",
                    icon: "heart.fill",
                    color: Theme.blue
                ) {
                    localFilter.maxGI = 35
                }
                PresetButton(
                    title: "Высокий белок",
                    subtitle: "≥ 15г белка",
                    icon: "bolt.fill",
                    color: Theme.purple
                ) {
                    localFilter.minProtein = 15
                }
                PresetButton(
                    title: "Лёгкие блюда",
                    subtitle: "< 100 ккал",
                    icon: "sparkles",
                    color: Theme.red
                ) {
                    localFilter.maxCalories = 100
                }
            }
        }
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
        .overlay(
            RoundedRectangle(cornerRadius: Theme.cardRadius)
                .stroke(Theme.border, lineWidth: 1)
        )
    }
}

// MARK: - Preset Button

struct PresetButton: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundStyle(color)
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                Text(subtitle)
                    .font(.system(size: 11))
                    .foregroundStyle(Theme.textSecondary)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(color.opacity(0.07))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}
