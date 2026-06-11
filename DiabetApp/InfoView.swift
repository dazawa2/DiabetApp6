import SwiftUI

struct InfoView: View {
    @ObservedObject private var lang = Lang.shared

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        DisclaimerCard()
                        BreadUnitCard()
                        InsulinCard()
                        HighCarbFoodsCard()
                        CarbOnlyCard()
                        SlowDigestionCard()
                        SourceCard()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                }
            }
            .navigationTitle(lang.t("tabInfo"))
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - Disclaimer
private struct DisclaimerCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "info.circle.fill")
                    .font(.system(size: 22))
                    .foregroundStyle(Theme.blue)
                Text("Памятка по диабету")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
            }
            Text("Данная памятка призвана помочь Вам как можно больше узнать о диабете, чтобы справиться с Вашим заболеванием. Это не означает, что она может заменить собой консультацию у специалиста.")
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
            Text("Здесь содержится материал, который поможет Вам самостоятельно контролировать заболевание.")
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.blue.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.blue.opacity(0.25), lineWidth: 1))
    }
}

// MARK: - Bread Unit
private struct BreadUnitCard: View {
    var body: some View {
        MemoSectionCard(
            symbol: "scalemass.fill",
            tint: Theme.green,
            title: "Хлебная единица",
            bodyText: "Введение инсулина является той основой, которая позволяет добиться нормального образа жизни и предотвратить развитие осложнений, обеспечивая должный контроль заболевания.",
            highlight: "1 хлебная единица = 10–12 г углеводов"
        )
    }
}

// MARK: - Insulin Card
private struct InsulinCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                iconBox(symbol: "syringe.fill", tint: Theme.red)
                Text("Инсулин")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
            }
            Text("Обычно в начале лечения инсулином на каждую хлебную единицу (10 г углеводов) вводится 1 единица инсулина короткого действия.")
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
            ExampleBubble(text: "Пример: 2 небольших яблока → 2 единицы инсулина короткого действия")
            Text("У каждого человека потребности в инсулине строго индивидуальны — обсудите все вопросы со специалистом по диабету.")
                .font(.system(size: 14))
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }
}

// MARK: - High Carb Foods
private struct HighCarbFoodsCard: View {
    private let foods: [(String, String)] = [
        ("🍞", "Все сорта хлеба, рис, макаронные изделия, овсяные хлопья и другие крупы"),
        ("🥔", "Картофель, сладкая кукуруза"),
        ("🥛", "Молоко и жидкие молочные продукты"),
        ("🍎", "Все виды фруктов, а также сухофрукты"),
        ("🧃", "Глюкоза и сахароза в любой форме, напитки, содержащие сахарозу"),
        ("🍰", "Выпечка, шоколад, конфеты"),
        ("🍯", "Джем, мармелад, мёд"),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                iconBox(symbol: "exclamationmark.triangle.fill", tint: Color.orange)
                Text("Продукты, повышающие сахар")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
            }
            Text("Необходимо знать, какие продукты могут вызывать повышение уровня сахара в крови. К продуктам с высоким содержанием углеводов относятся:")
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
            VStack(alignment: .leading, spacing: 8) {
                ForEach(foods, id: \.0) { item in
                    FoodRow(emoji: item.0, text: item.1)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }
}

// MARK: - Carbs Only
private struct CarbOnlyCard: View {
    var body: some View {
        MemoSectionCard(
            symbol: "checkmark.seal.fill",
            tint: Theme.purple,
            title: "Только углеводы",
            bodyText: "Только углеводы способны вызывать повышение уровня сахара в крови. При потреблении жира, белка или продуктов, которые содержат преимущественно воду, уровень сахара в крови не увеличивается.",
            highlight: nil
        )
    }
}

// MARK: - Slow Digestion
private struct SlowDigestionCard: View {
    var body: some View {
        MemoSectionCard(
            symbol: "leaf.fill",
            tint: Theme.green,
            title: "Сбалансированное питание",
            bodyText: "При потреблении углеводов одновременно с большим количеством жиров или пищевых волокон пищеварение замедляется. Поэтому необходимо придерживаться здорового, сбалансированного питания.",
            highlight: nil
        )
    }
}

// MARK: - Source
private struct SourceCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Источники")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.textSecondary)
            Text("Материалы научного эндокринологического центра «Росмедтехнологии» и сайта diabet-calc.ru. Программа «Диабет и диета».")
                .font(.system(size: 13))
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Theme.appBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }
}

// MARK: - Reusable Components
private struct MemoSectionCard: View {
    let symbol: String
    let tint: Color
    let title: String
    let bodyText: String
    let highlight: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                iconBox(symbol: symbol, tint: tint)
                Text(title)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Theme.textPrimary)
            }
            if let h = highlight {
                Text(h)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(tint)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(tint.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            Text(bodyText)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }
}

private struct FoodRow: View {
    let emoji: String
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Text(emoji).font(.system(size: 18))
            Text(text)
                .font(.system(size: 14))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
    }
}

private struct ExampleBubble: View {
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "lightbulb.fill")
                .font(.system(size: 13))
                .foregroundStyle(Color.orange)
                .padding(.top, 2)
            Text(text)
                .font(.system(size: 14))
                .foregroundStyle(Theme.textBody)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(10)
        .background(Color.orange.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

@ViewBuilder
private func iconBox(symbol: String, tint: Color) -> some View {
    RoundedRectangle(cornerRadius: 8)
        .fill(tint.opacity(0.12))
        .frame(width: 36, height: 36)
        .overlay(
            Image(systemName: symbol)
                .font(.system(size: 16))
                .foregroundStyle(tint)
        )
}

#Preview {
    InfoView()
}
