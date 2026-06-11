import Foundation

extension Translations {
    /// Nutrient labels, gauge strings and Info-tab content for all 19 languages.
    static let extras: [String: [String: String]] = [
        "ru": [
            "cal": "Калории", "carbs": "Углеводы", "prot": "Белки", "fat": "Жиры", "fiber": "Клетчатка", "sugar": "Сахара", "kcal": "ккал", "g": "г", "noData": "Нет данных",
            "infoNutrition": "Питание", "infoNutritionText": "Избегайте простых сахаров, отдавайте предпочтение сложным углеводам и клетчатке.",
            "infoActivity": "Активность", "infoActivityText": "Регулярная ходьба и умеренные физические упражнения (минимум 30 минут в день).",
            "infoMonitor": "Мониторинг", "infoMonitorText": "Ежедневно проверяйте уровень глюкозы в крови натощак и через 2 часа после еды.",
            "more": "Подробнее", "schedule": "График"
        ],
        "en": [
            "cal": "Calories", "carbs": "Carbs", "prot": "Protein", "fat": "Fat", "fiber": "Fiber", "sugar": "Sugars", "kcal": "kcal", "g": "g", "noData": "No data",
            "infoNutrition": "Nutrition", "infoNutritionText": "Avoid simple sugars; prefer complex carbohydrates and fiber.",
            "infoActivity": "Activity", "infoActivityText": "Regular walking and moderate exercise (at least 30 minutes a day).",
            "infoMonitor": "Monitoring", "infoMonitorText": "Check your blood glucose daily — fasting and 2 hours after meals.",
            "more": "Learn more", "schedule": "Schedule"
        ],
        "es": [
            "cal": "Calorías", "carbs": "Carbohidratos", "prot": "Proteínas", "fat": "Grasas", "fiber": "Fibra", "sugar": "Azúcares", "kcal": "kcal", "g": "g", "noData": "Sin datos",
            "infoNutrition": "Alimentación", "infoNutritionText": "Evita los azúcares simples; prefiere carbohidratos complejos y fibra.",
            "infoActivity": "Actividad", "infoActivityText": "Caminatas regulares y ejercicio moderado (mínimo 30 minutos al día).",
            "infoMonitor": "Monitoreo", "infoMonitorText": "Controla tu glucosa diariamente: en ayunas y 2 horas después de comer.",
            "more": "Más información", "schedule": "Horario"
        ],
        "de": [
            "cal": "Kalorien", "carbs": "Kohlenhydrate", "prot": "Eiweiß", "fat": "Fett", "fiber": "Ballaststoffe", "sugar": "Zucker", "kcal": "kcal", "g": "g", "noData": "Keine Daten",
            "infoNutrition": "Ernährung", "infoNutritionText": "Vermeiden Sie einfache Zucker; bevorzugen Sie komplexe Kohlenhydrate und Ballaststoffe.",
            "infoActivity": "Aktivität", "infoActivityText": "Regelmäßiges Gehen und moderate Bewegung (mindestens 30 Minuten täglich).",
            "infoMonitor": "Überwachung", "infoMonitorText": "Messen Sie Ihren Blutzucker täglich – nüchtern und 2 Stunden nach dem Essen.",
            "more": "Mehr erfahren", "schedule": "Zeitplan"
        ],
        "fr": [
            "cal": "Calories", "carbs": "Glucides", "prot": "Protéines", "fat": "Lipides", "fiber": "Fibres", "sugar": "Sucres", "kcal": "kcal", "g": "g", "noData": "Pas de données",
            "infoNutrition": "Alimentation", "infoNutritionText": "Évitez les sucres simples ; privilégiez les glucides complexes et les fibres.",
            "infoActivity": "Activité", "infoActivityText": "Marche régulière et exercice modéré (au moins 30 minutes par jour).",
            "infoMonitor": "Surveillance", "infoMonitorText": "Contrôlez votre glycémie chaque jour : à jeun et 2 heures après les repas.",
            "more": "En savoir plus", "schedule": "Planning"
        ],
        "it": [
            "cal": "Calorie", "carbs": "Carboidrati", "prot": "Proteine", "fat": "Grassi", "fiber": "Fibre", "sugar": "Zuccheri", "kcal": "kcal", "g": "g", "noData": "Nessun dato",
            "infoNutrition": "Alimentazione", "infoNutritionText": "Evita gli zuccheri semplici; preferisci carboidrati complessi e fibre.",
            "infoActivity": "Attività", "infoActivityText": "Camminata regolare ed esercizio moderato (almeno 30 minuti al giorno).",
            "infoMonitor": "Monitoraggio", "infoMonitorText": "Controlla la glicemia ogni giorno: a digiuno e 2 ore dopo i pasti.",
            "more": "Scopri di più", "schedule": "Programma"
        ],
        "pt": [
            "cal": "Calorias", "carbs": "Carboidratos", "prot": "Proteínas", "fat": "Gorduras", "fiber": "Fibras", "sugar": "Açúcares", "kcal": "kcal", "g": "g", "noData": "Sem dados",
            "infoNutrition": "Alimentação", "infoNutritionText": "Evite açúcares simples; prefira carboidratos complexos e fibras.",
            "infoActivity": "Atividade", "infoActivityText": "Caminhadas regulares e exercícios moderados (mínimo 30 minutos por dia).",
            "infoMonitor": "Monitoramento", "infoMonitorText": "Verifique sua glicose diariamente: em jejum e 2 horas após as refeições.",
            "more": "Saiba mais", "schedule": "Agenda"
        ],
        "pl": [
            "cal": "Kalorie", "carbs": "Węglowodany", "prot": "Białko", "fat": "Tłuszcze", "fiber": "Błonnik", "sugar": "Cukry", "kcal": "kcal", "g": "g", "noData": "Brak danych",
            "infoNutrition": "Odżywianie", "infoNutritionText": "Unikaj cukrów prostych; wybieraj węglowodany złożone i błonnik.",
            "infoActivity": "Aktywność", "infoActivityText": "Regularne spacery i umiarkowane ćwiczenia (minimum 30 minut dziennie).",
            "infoMonitor": "Monitorowanie", "infoMonitorText": "Codziennie sprawdzaj poziom glukozy: na czczo i 2 godziny po posiłku.",
            "more": "Więcej", "schedule": "Harmonogram"
        ],
        "uk": [
            "cal": "Калорії", "carbs": "Вуглеводи", "prot": "Білки", "fat": "Жири", "fiber": "Клітковина", "sugar": "Цукри", "kcal": "ккал", "g": "г", "noData": "Немає даних",
            "infoNutrition": "Харчування", "infoNutritionText": "Уникайте простих цукрів, віддавайте перевагу складним вуглеводам і клітковині.",
            "infoActivity": "Активність", "infoActivityText": "Регулярна ходьба та помірні фізичні вправи (мінімум 30 хвилин на день).",
            "infoMonitor": "Моніторинг", "infoMonitorText": "Щодня перевіряйте рівень глюкози: натще і через 2 години після їжі.",
            "more": "Докладніше", "schedule": "Розклад"
        ],
        "nl": [
            "cal": "Calorieën", "carbs": "Koolhydraten", "prot": "Eiwitten", "fat": "Vetten", "fiber": "Vezels", "sugar": "Suikers", "kcal": "kcal", "g": "g", "noData": "Geen gegevens",
            "infoNutrition": "Voeding", "infoNutritionText": "Vermijd eenvoudige suikers; kies voor complexe koolhydraten en vezels.",
            "infoActivity": "Beweging", "infoActivityText": "Regelmatig wandelen en matige lichaamsbeweging (minstens 30 minuten per dag).",
            "infoMonitor": "Monitoring", "infoMonitorText": "Controleer dagelijks je bloedglucose: nuchter en 2 uur na de maaltijd.",
            "more": "Meer info", "schedule": "Schema"
        ],
        "sv": [
            "cal": "Kalorier", "carbs": "Kolhydrater", "prot": "Protein", "fat": "Fett", "fiber": "Fibrer", "sugar": "Sockerarter", "kcal": "kcal", "g": "g", "noData": "Inga data",
            "infoNutrition": "Kost", "infoNutritionText": "Undvik enkla sockerarter; välj komplexa kolhydrater och fibrer.",
            "infoActivity": "Aktivitet", "infoActivityText": "Regelbundna promenader och måttlig motion (minst 30 minuter om dagen).",
            "infoMonitor": "Övervakning", "infoMonitorText": "Kontrollera ditt blodsocker dagligen: fastande och 2 timmar efter måltid.",
            "more": "Läs mer", "schedule": "Schema"
        ],
        "cs": [
            "cal": "Kalorie", "carbs": "Sacharidy", "prot": "Bílkoviny", "fat": "Tuky", "fiber": "Vláknina", "sugar": "Cukry", "kcal": "kcal", "g": "g", "noData": "Žádná data",
            "infoNutrition": "Strava", "infoNutritionText": "Vyhýbejte se jednoduchým cukrům; dávejte přednost složeným sacharidům a vláknině.",
            "infoActivity": "Aktivita", "infoActivityText": "Pravidelná chůze a mírné cvičení (alespoň 30 minut denně).",
            "infoMonitor": "Monitorování", "infoMonitorText": "Denně kontrolujte hladinu glukózy: nalačno a 2 hodiny po jídle.",
            "more": "Více", "schedule": "Rozvrh"
        ],
        "el": [
            "cal": "Θερμίδες", "carbs": "Υδατάνθρακες", "prot": "Πρωτεΐνες", "fat": "Λιπαρά", "fiber": "Φυτικές ίνες", "sugar": "Σάκχαρα", "kcal": "kcal", "g": "γρ", "noData": "Χωρίς δεδομένα",
            "infoNutrition": "Διατροφή", "infoNutritionText": "Αποφύγετε τα απλά σάκχαρα· προτιμήστε σύνθετους υδατάνθρακες και φυτικές ίνες.",
            "infoActivity": "Δραστηριότητα", "infoActivityText": "Τακτικό περπάτημα και μέτρια άσκηση (τουλάχιστον 30 λεπτά την ημέρα).",
            "infoMonitor": "Παρακολούθηση", "infoMonitorText": "Ελέγχετε καθημερινά τη γλυκόζη: νηστικοί και 2 ώρες μετά το φαγητό.",
            "more": "Περισσότερα", "schedule": "Πρόγραμμα"
        ],
        "zh": [
            "cal": "卡路里", "carbs": "碳水化合物", "prot": "蛋白质", "fat": "脂肪", "fiber": "膳食纤维", "sugar": "糖", "kcal": "千卡", "g": "克", "noData": "暂无数据",
            "infoNutrition": "饮食", "infoNutritionText": "避免简单糖类，优先选择复合碳水化合物和膳食纤维。",
            "infoActivity": "运动", "infoActivityText": "定期步行和适度锻炼（每天至少30分钟）。",
            "infoMonitor": "监测", "infoMonitorText": "每天检查血糖：空腹及餐后2小时。",
            "more": "了解更多", "schedule": "计划"
        ],
        "ja": [
            "cal": "カロリー", "carbs": "炭水化物", "prot": "タンパク質", "fat": "脂質", "fiber": "食物繊維", "sugar": "糖類", "kcal": "kcal", "g": "g", "noData": "データなし",
            "infoNutrition": "食事", "infoNutritionText": "単純糖質を避け、複合炭水化物と食物繊維を優先しましょう。",
            "infoActivity": "運動", "infoActivityText": "定期的なウォーキングと適度な運動（1日最低30分）。",
            "infoMonitor": "モニタリング", "infoMonitorText": "毎日血糖値を確認しましょう：空腹時と食後2時間。",
            "more": "詳しく", "schedule": "スケジュール"
        ],
        "ko": [
            "cal": "칼로리", "carbs": "탄수화물", "prot": "단백질", "fat": "지방", "fiber": "식이섬유", "sugar": "당류", "kcal": "kcal", "g": "g", "noData": "데이터 없음",
            "infoNutrition": "식단", "infoNutritionText": "단순당을 피하고 복합 탄수화물과 식이섬유를 선택하세요.",
            "infoActivity": "활동", "infoActivityText": "규칙적인 걷기와 적당한 운동(하루 최소 30분).",
            "infoMonitor": "모니터링", "infoMonitorText": "매일 혈당을 확인하세요: 공복 및 식후 2시간.",
            "more": "더 보기", "schedule": "일정"
        ],
        "ar": [
            "cal": "سعرات", "carbs": "كربوهيدرات", "prot": "بروتين", "fat": "دهون", "fiber": "ألياف", "sugar": "سكريات", "kcal": "سعرة", "g": "غ", "noData": "لا بيانات",
            "infoNutrition": "التغذية", "infoNutritionText": "تجنب السكريات البسيطة وفضّل الكربوهيدرات المعقدة والألياف.",
            "infoActivity": "النشاط", "infoActivityText": "المشي المنتظم والتمارين المعتدلة (30 دقيقة يوميًا على الأقل).",
            "infoMonitor": "المراقبة", "infoMonitorText": "افحص مستوى الجلوكوز يوميًا: على الريق وبعد ساعتين من الأكل.",
            "more": "المزيد", "schedule": "الجدول"
        ],
        "tr": [
            "cal": "Kalori", "carbs": "Karbonhidrat", "prot": "Protein", "fat": "Yağ", "fiber": "Lif", "sugar": "Şeker", "kcal": "kkal", "g": "g", "noData": "Veri yok",
            "infoNutrition": "Beslenme", "infoNutritionText": "Basit şekerlerden kaçının; kompleks karbonhidratları ve lifi tercih edin.",
            "infoActivity": "Aktivite", "infoActivityText": "Düzenli yürüyüş ve orta düzey egzersiz (günde en az 30 dakika).",
            "infoMonitor": "Takip", "infoMonitorText": "Glikoz seviyenizi her gün kontrol edin: açken ve yemekten 2 saat sonra.",
            "more": "Daha fazla", "schedule": "Program"
        ],
        "hi": [
            "cal": "कैलोरी", "carbs": "कार्बोहाइड्रेट", "prot": "प्रोटीन", "fat": "वसा", "fiber": "फाइबर", "sugar": "शर्करा", "kcal": "किलो कैलोरी", "g": "ग्राम", "noData": "डेटा नहीं",
            "infoNutrition": "पोषण", "infoNutritionText": "सरल शर्करा से बचें; जटिल कार्बोहाइड्रेट और फाइबर को प्राथमिकता दें।",
            "infoActivity": "गतिविधि", "infoActivityText": "नियमित पैदल चलना और मध्यम व्यायाम (दिन में कम से कम 30 मिनट)।",
            "infoMonitor": "निगरानी", "infoMonitorText": "रोज़ाना ग्लूकोज़ जाँचें: खाली पेट और भोजन के 2 घंटे बाद।",
            "more": "और जानें", "schedule": "अनुसूची"
        ]
    ]
}
