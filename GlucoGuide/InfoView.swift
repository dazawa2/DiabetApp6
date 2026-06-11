import SwiftUI

struct InfoView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        subtitle
                        InfoCard(symbol: "fork.knife", tint: Theme.green,
                                 title: "Питание",
                                 text: "Избегайте простых сахаров, отдавайте предпочтение сложным углеводам и клетчатке.",
                                 cta: "Подробнее")
                        InfoCard(symbol: "figure.walk", tint: Theme.purple,
                                 title: "Активность",
                                 text: "Регулярная ходьба и умеренные физические упражнения (минимум 30 минут в день).",
                                 cta: "График")
                        InfoCard(symbol: "drop.fill", tint: Theme.red,
                                 title: "Мониторинг",
                                 text: "Ежедневно проверяйте уровень глюкозы в крови натощак и через 2 часа после еды.",
                                 cta: nil)
                        FeaturedMemoCard()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
                }
            }
            .navigationTitle("Информация")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var subtitle: some View {
        Text("Памятка для пациентов с СД 2 типа")
            .font(.system(size: 15))
            .foregroundStyle(Theme.textSecondary)
    }
}

struct InfoCard: View {
    let symbol: String
    let tint: Color
    let title: String
    let text: String
    let cta: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(tint.opacity(0.1))
                .frame(width: 48, height: 48)
                .overlay(Image(systemName: symbol).font(.system(size: 20)).foregroundStyle(tint))
            Text(title)
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(Theme.textPrimary)
            Text(text)
                .font(.system(size: 15))
                .foregroundStyle(Theme.textBody)
            if let cta {
                HStack(spacing: 4) {
                    Text(cta)
                        .font(.system(size: 14, weight: .medium))
                    Image(systemName: "chevron.right").font(.system(size: 11, weight: .semibold))
                }
                .foregroundStyle(Theme.blue)
                .padding(.top, 4)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }
}

struct FeaturedMemoCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: "heart.text.square.fill")
                .font(.system(size: 40))
                .foregroundStyle(.white)
            Text("Ваша цель — контроль")
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(.white)
            Text("Соблюдение простых правил поможет вам вести активный и здоровый образ жизни без осложнений.")
                .font(.system(size: 15))
                .foregroundStyle(.white.opacity(0.95))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .background(Theme.brightBlue)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
    }
}

#Preview {
    InfoView()
}
