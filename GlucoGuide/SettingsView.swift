import SwiftUI

struct SettingsView: View {
    @State private var unit: String = "mmol/L"

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 32) {
                        profileCard
                        generalCard
                        dangerZone
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
                }
            }
            .navigationTitle("Настройки")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var profileCard: some View {
        HStack(spacing: 16) {
            Circle()
                .fill(Theme.brightBlue)
                .frame(width: 48, height: 48)
                .overlay(Image(systemName: "person.fill").foregroundStyle(.white))
            VStack(alignment: .leading, spacing: 2) {
                Text("Александр Иванов")
                    .font(.system(size: 17))
                    .foregroundStyle(Theme.textPrimary)
                Text("Профиль и аккаунт")
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
            }
            Spacer()
            Image(systemName: "chevron.right").foregroundStyle(Theme.textSecondary)
        }
        .padding(16)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }

    private var generalCard: some View {
        VStack(spacing: 0) {
            SettingsRow(symbol: "bell.fill", tint: Theme.indigo, title: "Уведомления")
            Divider().overlay(Theme.border)
            unitsRow
            Divider().overlay(Theme.border)
            SettingsRow(symbol: "globe", tint: Theme.brightBlue, title: "Язык", trailing: "Русский")
            Divider().overlay(Theme.border)
            SettingsRow(symbol: "info.circle.fill", tint: Theme.iconChip, iconColor: Theme.textBody, title: "О приложении")
        }
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
        .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
    }

    private var unitsRow: some View {
        HStack(spacing: 16) {
            iconChip(symbol: "ruler.fill", tint: Theme.greenBadge, iconColor: .white)
            Text("Единицы\nизмерения")
                .font(.system(size: 17))
                .foregroundStyle(Theme.textPrimary)
            Spacer()
            unitToggle
        }
        .padding(16)
    }

    private var unitToggle: some View {
        HStack(spacing: 0) {
            ForEach(["mmol/L", "mg/dL"], id: \.self) { value in
                Text(value)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(unit == value ? Theme.blue : Theme.textSecondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(unit == value ? Color.white : Color.clear)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .onTapGesture { unit = value }
            }
        }
        .padding(4)
        .background(Theme.searchBackground)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private func iconChip(symbol: String, tint: Color, iconColor: Color) -> some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(tint)
            .frame(width: 32, height: 32)
            .overlay(Image(systemName: symbol).font(.system(size: 15)).foregroundStyle(iconColor))
    }

    private var dangerZone: some View {
        VStack(spacing: 24) {
            Text("Выйти из аккаунта")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Theme.red)
                .frame(maxWidth: .infinity)
                .padding(16)
                .background(Theme.card)
                .clipShape(RoundedRectangle(cornerRadius: Theme.smallRadius))
                .overlay(RoundedRectangle(cornerRadius: Theme.smallRadius).stroke(Theme.border, lineWidth: 1))
            Text("Версия 2.4.1 (Build 108)")
                .font(.system(size: 15))
                .foregroundStyle(Theme.textSecondary)
        }
    }
}

struct SettingsRow: View {
    let symbol: String
    let tint: Color
    var iconColor: Color = .white
    let title: String
    var trailing: String? = nil

    var body: some View {
        HStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 8)
                .fill(tint)
                .frame(width: 32, height: 32)
                .overlay(Image(systemName: symbol).font(.system(size: 15)).foregroundStyle(iconColor))
            Text(title)
                .font(.system(size: 17))
                .foregroundStyle(Theme.textPrimary)
            Spacer()
            if let trailing {
                Text(trailing)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.textSecondary)
            }
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.textSecondary)
        }
        .padding(16)
    }
}

#Preview {
    SettingsView()
}
