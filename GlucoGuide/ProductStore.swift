import SwiftUI

@MainActor
final class ProductStore: ObservableObject {
    @Published var products: [Product] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil

    private let baseURL = "https://uxknlyrbucamoffhyhns.supabase.co"
    private let anonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InV4a25seXJidWNhbW9mZmh5aG5zIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODEyMDIzMzAsImV4cCI6MjA5Njc3ODMzMH0.is_c9Y5OP376foj4DEz83ac-csJ8stOW7TYtmzlZkEo"

    func load() async {
        guard products.isEmpty else { return }
        isLoading = true
        errorMessage = nil
        do {
            let url = URL(string: "\(baseURL)/rest/v1/products?select=id,name,gi,gi_level,symbol,symbol_color,category,calories,carbs,protein,fat,fiber,sugar,serving,description,tip1,tip2,tip3,name_i18n,desc_i18n&order=name")!
            var request = URLRequest(url: url)
            request.setValue("Bearer \(anonKey)", forHTTPHeaderField: "Authorization")
            request.setValue(anonKey, forHTTPHeaderField: "apikey")
            request.setValue("application/json", forHTTPHeaderField: "Accept")
            let (data, _) = try await URLSession.shared.data(for: request)
            let rows = try JSONDecoder().decode([ProductDTO].self, from: data)
            products = rows.map(Product.init(from:))
        } catch {
            NSLog("ProductStore load error: %@", error.localizedDescription)
            errorMessage = "Не удалось загрузить продукты. Используются локальные данные."
            products = Product.sample
        }
        isLoading = false
    }

    func reload() async {
        products = []
        await load()
    }
}
