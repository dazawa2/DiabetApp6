import Foundation

/// UI string tables for all 19 supported languages.
enum Translations {
    static let tables: [String: [String: String]] = {
        var t = groupA
        for (k, v) in groupB { t[k] = v }
        for (k, v) in groupC { t[k] = v }
        for (code, dict) in extras {
            t[code] = (t[code] ?? [:]).merging(dict) { _, new in new }
        }
        for (code, dict) in favAboutExtras {
            t[code] = (t[code] ?? [:]).merging(dict) { _, new in new }
        }
        return t
    }()

    // ru, en, es, de, fr, it
    static let groupA: [String: [String: String]] = [
        "ru": [
            "tabInfo": "Информация", "tabProducts": "Продукты", "tabFavorites": "Избранное", "tabSettings": "Настройки",
            "products": "продуктов", "loading": "Загрузка продуктов...", "retry": "Повтор", "search": "Поиск продуктов...",
            "recDay": "РЕКОМЕНДАЦИЯ ДНЯ", "greenVeg": "Зеленые овощи", "seeAll": "См. все",
            "emptyTitle": "Ничего не найдено", "emptyMsg": "Попробуйте изменить запрос.",
            "catVeg": "Овощи", "catFruit": "Фрукты", "catProt": "Белки", "catGrain": "Злаки", "catDairy": "Молочные", "catNuts": "Орехи", "catBev": "Напитки",
            "giLow": "Низкий", "giMed": "Средний", "giHigh": "Высокий", "giNone": "Отсутствует", "gi": "ГИ", "noGI": "Без ГИ",
            "giIndex": "Гликемический индекс", "nutrition": "Питательная ценность", "per": "на", "aboutProduct": "О продукте", "tips": "Советы для диабетиков", "of100": "из 100",
            "infoSubtitle": "Памятка для пациентов с СД 2 типа", "goalTitle": "Ваша цель — контроль",
            "goalText": "Соблюдение простых правил поможет вам вести активный и здоровый образ жизни без осложнений.",
            "profileSubtitle": "Профиль и аккаунт", "darkMode": "Тёмная тема", "notifications": "Уведомления", "units": "Единицы\nизмерения",
            "language": "Язык", "aboutApp": "О приложении", "signOut": "Выйти из аккаунта", "version": "Версия"
        ],
        "en": [
            "tabInfo": "Info", "tabProducts": "Products", "tabFavorites": "Favorites", "tabSettings": "Settings",
            "products": "products", "loading": "Loading products...", "retry": "Retry", "search": "Search products...",
            "recDay": "TIP OF THE DAY", "greenVeg": "Green vegetables", "seeAll": "See all",
            "emptyTitle": "Nothing found", "emptyMsg": "Try changing your search.",
            "catVeg": "Vegetables", "catFruit": "Fruits", "catProt": "Proteins", "catGrain": "Grains", "catDairy": "Dairy", "catNuts": "Nuts", "catBev": "Drinks",
            "giLow": "Low", "giMed": "Medium", "giHigh": "High", "giNone": "None", "gi": "GI", "noGI": "No GI",
            "giIndex": "Glycemic index", "nutrition": "Nutrition facts", "per": "per", "aboutProduct": "About product", "tips": "Tips for diabetics", "of100": "out of 100",
            "infoSubtitle": "Guide for type 2 diabetes patients", "goalTitle": "Your goal is control",
            "goalText": "Following simple rules will help you lead an active and healthy life without complications.",
            "profileSubtitle": "Profile & account", "darkMode": "Dark mode", "notifications": "Notifications", "units": "Units",
            "language": "Language", "aboutApp": "About app", "signOut": "Sign out", "version": "Version"
        ],
        "es": [
            "tabInfo": "Información", "tabProducts": "Productos", "tabFavorites": "Favoritos", "tabSettings": "Ajustes",
            "products": "productos", "loading": "Cargando productos...", "retry": "Reintentar", "search": "Buscar productos...",
            "recDay": "RECOMENDACIÓN DEL DÍA", "greenVeg": "Verduras verdes", "seeAll": "Ver todo",
            "emptyTitle": "No se encontró nada", "emptyMsg": "Intenta cambiar la búsqueda.",
            "catVeg": "Verduras", "catFruit": "Frutas", "catProt": "Proteínas", "catGrain": "Cereales", "catDairy": "Lácteos", "catNuts": "Frutos secos", "catBev": "Bebidas",
            "giLow": "Bajo", "giMed": "Medio", "giHigh": "Alto", "giNone": "Ninguno", "gi": "IG", "noGI": "Sin IG",
            "giIndex": "Índice glucémico", "nutrition": "Valor nutricional", "per": "por", "aboutProduct": "Sobre el producto", "tips": "Consejos para diabéticos", "of100": "de 100",
            "infoSubtitle": "Guía para pacientes con diabetes tipo 2", "goalTitle": "Tu meta es el control",
            "goalText": "Seguir reglas simples te ayudará a llevar una vida activa y saludable sin complicaciones.",
            "profileSubtitle": "Perfil y cuenta", "darkMode": "Tema oscuro", "notifications": "Notificaciones", "units": "Unidades",
            "language": "Idioma", "aboutApp": "Sobre la app", "signOut": "Cerrar sesión", "version": "Versión"
        ],
        "de": [
            "tabInfo": "Information", "tabProducts": "Produkte", "tabFavorites": "Favoriten", "tabSettings": "Einstellungen",
            "products": "Produkte", "loading": "Produkte werden geladen...", "retry": "Wiederholen", "search": "Produkte suchen...",
            "recDay": "EMPFEHLUNG DES TAGES", "greenVeg": "Grünes Gemüse", "seeAll": "Alle anzeigen",
            "emptyTitle": "Nichts gefunden", "emptyMsg": "Versuchen Sie eine andere Suche.",
            "catVeg": "Gemüse", "catFruit": "Obst", "catProt": "Proteine", "catGrain": "Getreide", "catDairy": "Milchprodukte", "catNuts": "Nüsse", "catBev": "Getränke",
            "giLow": "Niedrig", "giMed": "Mittel", "giHigh": "Hoch", "giNone": "Keiner", "gi": "GI", "noGI": "Ohne GI",
            "giIndex": "Glykämischer Index", "nutrition": "Nährwerte", "per": "pro", "aboutProduct": "Über das Produkt", "tips": "Tipps für Diabetiker", "of100": "von 100",
            "infoSubtitle": "Leitfaden für Typ-2-Diabetiker", "goalTitle": "Ihr Ziel ist Kontrolle",
            "goalText": "Einfache Regeln helfen Ihnen, ein aktives und gesundes Leben ohne Komplikationen zu führen.",
            "profileSubtitle": "Profil & Konto", "darkMode": "Dunkles Design", "notifications": "Mitteilungen", "units": "Einheiten",
            "language": "Sprache", "aboutApp": "Über die App", "signOut": "Abmelden", "version": "Version"
        ],
        "fr": [
            "tabInfo": "Informations", "tabProducts": "Produits", "tabFavorites": "Favoris", "tabSettings": "Réglages",
            "products": "produits", "loading": "Chargement des produits...", "retry": "Réessayer", "search": "Rechercher des produits...",
            "recDay": "RECOMMANDATION DU JOUR", "greenVeg": "Légumes verts", "seeAll": "Voir tout",
            "emptyTitle": "Rien trouvé", "emptyMsg": "Essayez de modifier la recherche.",
            "catVeg": "Légumes", "catFruit": "Fruits", "catProt": "Protéines", "catGrain": "Céréales", "catDairy": "Produits laitiers", "catNuts": "Noix", "catBev": "Boissons",
            "giLow": "Bas", "giMed": "Moyen", "giHigh": "Élevé", "giNone": "Aucun", "gi": "IG", "noGI": "Sans IG",
            "giIndex": "Index glycémique", "nutrition": "Valeurs nutritionnelles", "per": "pour", "aboutProduct": "À propos du produit", "tips": "Conseils pour diabétiques", "of100": "sur 100",
            "infoSubtitle": "Guide pour les patients diabétiques de type 2", "goalTitle": "Votre objectif : le contrôle",
            "goalText": "Suivre des règles simples vous aidera à mener une vie active et saine sans complications.",
            "profileSubtitle": "Profil et compte", "darkMode": "Thème sombre", "notifications": "Notifications", "units": "Unités",
            "language": "Langue", "aboutApp": "À propos", "signOut": "Se déconnecter", "version": "Version"
        ],
        "it": [
            "tabInfo": "Informazioni", "tabProducts": "Prodotti", "tabFavorites": "Preferiti", "tabSettings": "Impostazioni",
            "products": "prodotti", "loading": "Caricamento prodotti...", "retry": "Riprova", "search": "Cerca prodotti...",
            "recDay": "CONSIGLIO DEL GIORNO", "greenVeg": "Verdure verdi", "seeAll": "Vedi tutto",
            "emptyTitle": "Nessun risultato", "emptyMsg": "Prova a modificare la ricerca.",
            "catVeg": "Verdure", "catFruit": "Frutta", "catProt": "Proteine", "catGrain": "Cereali", "catDairy": "Latticini", "catNuts": "Frutta secca", "catBev": "Bevande",
            "giLow": "Basso", "giMed": "Medio", "giHigh": "Alto", "giNone": "Nessuno", "gi": "IG", "noGI": "Senza IG",
            "giIndex": "Indice glicemico", "nutrition": "Valori nutrizionali", "per": "per", "aboutProduct": "Sul prodotto", "tips": "Consigli per diabetici", "of100": "su 100",
            "infoSubtitle": "Guida per pazienti con diabete di tipo 2", "goalTitle": "Il tuo obiettivo è il controllo",
            "goalText": "Seguire semplici regole ti aiuterà a vivere una vita attiva e sana senza complicazioni.",
            "profileSubtitle": "Profilo e account", "darkMode": "Tema scuro", "notifications": "Notifiche", "units": "Unità",
            "language": "Lingua", "aboutApp": "Info sull'app", "signOut": "Esci", "version": "Versione"
        ]
    ]
}
