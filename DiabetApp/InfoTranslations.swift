import Foundation

// MARK: - Info section translations for all 19 languages

enum InfoStrings {

    struct MemoContent {
        let memoTitle: String
        let memoDisclaimer1: String
        let memoDisclaimer2: String
        let breadUnitTitle: String
        let breadUnitBody: String
        let breadUnitHighlight: String
        let insulinTitle: String
        let insulinBody: String
        let insulinExample: String
        let insulinNote: String
        let highCarbTitle: String
        let highCarbIntro: String
        let highCarbItems: [String]
        let carbOnlyTitle: String
        let carbOnlyBody: String
        let slowDigTitle: String
        let slowDigBody: String
        let sourceTitle: String
        let sourceBody: String
    }

    static func content(for code: String) -> MemoContent {
        return all[code] ?? all["ru"]!
    }

    // swiftlint:disable line_length
    static let all: [String: MemoContent] = [

        "ru": MemoContent(
            memoTitle: "Памятка по диабету",
            memoDisclaimer1: "Данная памятка призвана помочь Вам как можно больше узнать о диабете, чтобы справиться с Вашим заболеванием. Это не означает, что она может заменить собой консультацию у специалиста.",
            memoDisclaimer2: "Здесь содержится материал, который поможет Вам самостоятельно контролировать заболевание.",
            breadUnitTitle: "Хлебная единица",
            breadUnitBody: "Введение инсулина является той основой, которая позволяет добиться нормального образа жизни и предотвратить развитие осложнений, обеспечивая должный контроль заболевания.",
            breadUnitHighlight: "1 хлебная единица = 10–12 г углеводов",
            insulinTitle: "Инсулин",
            insulinBody: "Обычно в начале лечения инсулином на каждую хлебную единицу (10 г углеводов) вводится 1 единица инсулина короткого действия.",
            insulinExample: "Пример: 2 небольших яблока → 2 единицы инсулина короткого действия",
            insulinNote: "У каждого человека потребности в инсулине строго индивидуальны — обсудите все вопросы со специалистом по диабету.",
            highCarbTitle: "Продукты, повышающие сахар",
            highCarbIntro: "Необходимо знать, какие продукты могут вызывать повышение уровня сахара в крови. К продуктам с высоким содержанием углеводов относятся:",
            highCarbItems: [
                "🍞 Все сорта хлеба, рис, макаронные изделия, овсяные хлопья и другие крупы",
                "🥔 Картофель, сладкая кукуруза",
                "🥛 Молоко и жидкие молочные продукты",
                "🍎 Все виды фруктов, а также сухофрукты",
                "🧃 Глюкоза и сахароза в любой форме, напитки, содержащие сахарозу",
                "🍰 Выпечка, шоколад, конфеты",
                "🍯 Джем, мармелад, мёд"
            ],
            carbOnlyTitle: "Только углеводы",
            carbOnlyBody: "Только углеводы способны вызывать повышение уровня сахара в крови. При потреблении жира, белка или продуктов, которые содержат преимущественно воду, уровень сахара в крови не увеличивается.",
            slowDigTitle: "Сбалансированное питание",
            slowDigBody: "При потреблении углеводов одновременно с большим количеством жиров или пищевых волокон пищеварение замедляется. Поэтому необходимо придерживаться здорового, сбалансированного питания.",
            sourceTitle: "Источники",
            sourceBody: "Материалы научного эндокринологического центра «Росмедтехнологии» и сайта diabet-calc.ru. Программа «Диабет и диета»."
        ),

        "en": MemoContent(
            memoTitle: "Diabetes Guide",
            memoDisclaimer1: "This guide is intended to help you learn as much as possible about diabetes to manage your condition. It does not replace consultation with a specialist.",
            memoDisclaimer2: "Here you will find material to help you manage your condition independently.",
            breadUnitTitle: "Bread Unit",
            breadUnitBody: "Insulin therapy is the foundation that allows you to achieve a normal lifestyle and prevent complications by ensuring proper control of your condition.",
            breadUnitHighlight: "1 bread unit = 10–12 g of carbohydrates",
            insulinTitle: "Insulin",
            insulinBody: "At the start of insulin treatment, 1 unit of short-acting insulin is usually given per bread unit (10 g of carbohydrates).",
            insulinExample: "Example: 2 small apples → 2 units of short-acting insulin",
            insulinNote: "Insulin needs are strictly individual for each person — discuss all questions with your diabetes specialist.",
            highCarbTitle: "Foods That Raise Blood Sugar",
            highCarbIntro: "You need to know which foods can raise blood sugar levels. High-carbohydrate foods include:",
            highCarbItems: [
                "🍞 All types of bread, rice, pasta, oats and other grains",
                "🥔 Potatoes, sweet corn",
                "🥛 Milk and liquid dairy products",
                "🍎 All types of fruit and dried fruit",
                "🧃 Glucose and sucrose in any form, drinks containing sugar",
                "🍰 Baked goods, chocolate, candy",
                "🍯 Jam, marmalade, honey"
            ],
            carbOnlyTitle: "Only Carbohydrates",
            carbOnlyBody: "Only carbohydrates can raise blood sugar levels. Consuming fat, protein or foods that are mainly water does not increase blood sugar.",
            slowDigTitle: "Balanced Nutrition",
            slowDigBody: "When carbohydrates are consumed alongside large amounts of fat or dietary fibre, digestion slows down. Therefore it is important to maintain a healthy, balanced diet.",
            sourceTitle: "Sources",
            sourceBody: "Materials from the Scientific Endocrinology Centre 'Rosmedtechnology' and the site diabet-calc.ru. Programme 'Diabetes & Diet'."
        ),

        "es": MemoContent(
            memoTitle: "Guía de Diabetes",
            memoDisclaimer1: "Esta guía está destinada a ayudarle a aprender todo lo posible sobre la diabetes para controlar su enfermedad. No reemplaza la consulta con un especialista.",
            memoDisclaimer2: "Aquí encontrará material que le ayudará a controlar su enfermedad de forma independiente.",
            breadUnitTitle: "Unidad de Pan",
            breadUnitBody: "La terapia con insulina es la base que le permite lograr un estilo de vida normal y prevenir complicaciones mediante un control adecuado de su enfermedad.",
            breadUnitHighlight: "1 unidad de pan = 10–12 g de carbohidratos",
            insulinTitle: "Insulina",
            insulinBody: "Al inicio del tratamiento con insulina, generalmente se administra 1 unidad de insulina de acción corta por unidad de pan (10 g de carbohidratos).",
            insulinExample: "Ejemplo: 2 manzanas pequeñas → 2 unidades de insulina de acción corta",
            insulinNote: "Las necesidades de insulina son estrictamente individuales — consulte todas las preguntas con su especialista en diabetes.",
            highCarbTitle: "Alimentos que Elevan el Azúcar",
            highCarbIntro: "Es necesario saber qué alimentos pueden elevar los niveles de azúcar en sangre. Los alimentos ricos en carbohidratos incluyen:",
            highCarbItems: [
                "🍞 Todo tipo de pan, arroz, pasta, avena y otros cereales",
                "🥔 Patatas, maíz dulce",
                "🥛 Leche y productos lácteos líquidos",
                "🍎 Todo tipo de frutas y frutas secas",
                "🧃 Glucosa y sacarosa en cualquier forma, bebidas con azúcar",
                "🍰 Productos horneados, chocolate, caramelos",
                "🍯 Mermelada, confitura, miel"
            ],
            carbOnlyTitle: "Solo los Carbohidratos",
            carbOnlyBody: "Solo los carbohidratos pueden elevar los niveles de azúcar en sangre. El consumo de grasas, proteínas o alimentos principalmente acuosos no aumenta el azúcar.",
            slowDigTitle: "Nutrición Equilibrada",
            slowDigBody: "Cuando los carbohidratos se consumen junto con grandes cantidades de grasas o fibra dietética, la digestión se ralentiza. Por ello, es importante mantener una dieta sana y equilibrada.",
            sourceTitle: "Fuentes",
            sourceBody: "Materiales del Centro Científico de Endocrinología 'Rosmedtechnology' y el sitio diabet-calc.ru. Programa 'Diabetes y Dieta'."
        ),

        "de": MemoContent(
            memoTitle: "Diabetes-Ratgeber",
            memoDisclaimer1: "Dieser Ratgeber soll Ihnen helfen, so viel wie möglich über Diabetes zu erfahren, um Ihre Erkrankung zu bewältigen. Er ersetzt nicht die Beratung durch einen Spezialisten.",
            memoDisclaimer2: "Hier finden Sie Material, das Ihnen hilft, Ihre Erkrankung selbstständig zu kontrollieren.",
            breadUnitTitle: "Broteinheit",
            breadUnitBody: "Die Insulintherapie ist die Grundlage, die es Ihnen ermöglicht, einen normalen Lebensstil zu erreichen und Komplikationen durch eine angemessene Kontrolle Ihrer Erkrankung zu verhindern.",
            breadUnitHighlight: "1 Broteinheit = 10–12 g Kohlenhydrate",
            insulinTitle: "Insulin",
            insulinBody: "Zu Beginn der Insulinbehandlung wird in der Regel 1 Einheit kurzwirkendes Insulin pro Broteinheit (10 g Kohlenhydrate) gegeben.",
            insulinExample: "Beispiel: 2 kleine Äpfel → 2 Einheiten kurzwirkendes Insulin",
            insulinNote: "Der Insulinbedarf ist streng individuell — besprechen Sie alle Fragen mit Ihrem Diabetesexperten.",
            highCarbTitle: "Blutzucker erhöhende Lebensmittel",
            highCarbIntro: "Sie müssen wissen, welche Lebensmittel den Blutzucker erhöhen können. Kohlenhydratreiche Lebensmittel umfassen:",
            highCarbItems: [
                "🍞 Alle Brotsorten, Reis, Nudeln, Haferflocken und andere Getreidesorten",
                "🥔 Kartoffeln, Zuckermais",
                "🥛 Milch und flüssige Milchprodukte",
                "🍎 Alle Obstarten und Trockenfrüchte",
                "🧃 Glukose und Saccharose in jeder Form, zuckerhaltige Getränke",
                "🍰 Backwaren, Schokolade, Süßigkeiten",
                "🍯 Marmelade, Konfitüre, Honig"
            ],
            carbOnlyTitle: "Nur Kohlenhydrate",
            carbOnlyBody: "Nur Kohlenhydrate können den Blutzucker erhöhen. Der Verzehr von Fett, Eiweiß oder hauptsächlich wasserhaltigen Lebensmitteln erhöht den Blutzucker nicht.",
            slowDigTitle: "Ausgewogene Ernährung",
            slowDigBody: "Wenn Kohlenhydrate zusammen mit viel Fett oder Ballaststoffen verzehrt werden, verlangsamt sich die Verdauung. Daher ist es wichtig, sich gesund und ausgewogen zu ernähren.",
            sourceTitle: "Quellen",
            sourceBody: "Materialien des Wissenschaftlichen Endokrinologiezentrums 'Rosmedtechnology' und der Website diabet-calc.ru. Programm 'Diabetes & Diät'."
        ),

        "fr": MemoContent(
            memoTitle: "Guide du Diabète",
            memoDisclaimer1: "Ce guide vise à vous aider à en savoir le plus possible sur le diabète pour maîtriser votre maladie. Il ne remplace pas une consultation avec un spécialiste.",
            memoDisclaimer2: "Vous trouverez ici du matériel qui vous aidera à contrôler votre maladie de manière autonome.",
            breadUnitTitle: "Unité Pain",
            breadUnitBody: "L'insulinothérapie est la base qui vous permet d'atteindre un mode de vie normal et de prévenir les complications grâce à un contrôle adéquat de votre maladie.",
            breadUnitHighlight: "1 unité pain = 10–12 g de glucides",
            insulinTitle: "Insuline",
            insulinBody: "Au début du traitement par insuline, 1 unité d'insuline à action rapide est généralement administrée par unité pain (10 g de glucides).",
            insulinExample: "Exemple : 2 petites pommes → 2 unités d'insuline à action rapide",
            insulinNote: "Les besoins en insuline sont strictement individuels — discutez de toutes les questions avec votre spécialiste du diabète.",
            highCarbTitle: "Aliments qui Élèvent la Glycémie",
            highCarbIntro: "Vous devez savoir quels aliments peuvent élever la glycémie. Les aliments riches en glucides comprennent :",
            highCarbItems: [
                "🍞 Tous types de pain, riz, pâtes, flocons d'avoine et autres céréales",
                "🥔 Pommes de terre, maïs doux",
                "🥛 Lait et produits laitiers liquides",
                "🍎 Tous types de fruits et fruits secs",
                "🧃 Glucose et saccharose sous toute forme, boissons sucrées",
                "🍰 Pâtisseries, chocolat, bonbons",
                "🍯 Confiture, marmelade, miel"
            ],
            carbOnlyTitle: "Seuls les Glucides",
            carbOnlyBody: "Seuls les glucides peuvent élever la glycémie. La consommation de graisses, de protéines ou d'aliments principalement aqueux n'augmente pas la glycémie.",
            slowDigTitle: "Alimentation Équilibrée",
            slowDigBody: "Lorsque les glucides sont consommés avec de grandes quantités de graisses ou de fibres alimentaires, la digestion ralentit. Il est donc important de maintenir une alimentation saine et équilibrée.",
            sourceTitle: "Sources",
            sourceBody: "Matériaux du Centre scientifique d'endocrinologie 'Rosmedtechnology' et du site diabet-calc.ru. Programme 'Diabète & Alimentation'."
        ),

        "it": MemoContent(
            memoTitle: "Guida al Diabete",
            memoDisclaimer1: "Questa guida è destinata ad aiutarvi a conoscere il più possibile il diabete per gestire la vostra malattia. Non sostituisce la consulenza di uno specialista.",
            memoDisclaimer2: "Qui troverete materiale che vi aiuterà a controllare la malattia in modo autonomo.",
            breadUnitTitle: "Unità Pane",
            breadUnitBody: "La terapia insulinica è la base che consente di raggiungere uno stile di vita normale e prevenire le complicanze attraverso un adeguato controllo della malattia.",
            breadUnitHighlight: "1 unità pane = 10–12 g di carboidrati",
            insulinTitle: "Insulina",
            insulinBody: "All'inizio della terapia insulinica si somministra di solito 1 unità di insulina ad azione rapida per ogni unità pane (10 g di carboidrati).",
            insulinExample: "Esempio: 2 piccole mele → 2 unità di insulina ad azione rapida",
            insulinNote: "Il fabbisogno di insulina è strettamente individuale — discutete tutte le domande con il vostro specialista del diabete.",
            highCarbTitle: "Alimenti che Alzano la Glicemia",
            highCarbIntro: "È necessario sapere quali alimenti possono aumentare la glicemia. Gli alimenti ricchi di carboidrati includono:",
            highCarbItems: [
                "🍞 Tutti i tipi di pane, riso, pasta, fiocchi d'avena e altri cereali",
                "🥔 Patate, mais dolce",
                "🥛 Latte e prodotti lattiero-caseari liquidi",
                "🍎 Tutti i tipi di frutta e frutta secca",
                "🧃 Glucosio e saccarosio in qualsiasi forma, bevande zuccherate",
                "🍰 Prodotti da forno, cioccolato, caramelle",
                "🍯 Marmellata, confettura, miele"
            ],
            carbOnlyTitle: "Solo i Carboidrati",
            carbOnlyBody: "Solo i carboidrati possono aumentare la glicemia. Il consumo di grassi, proteine o alimenti principalmente acquosi non aumenta la glicemia.",
            slowDigTitle: "Alimentazione Equilibrata",
            slowDigBody: "Quando i carboidrati vengono consumati insieme a grandi quantità di grassi o fibre alimentari, la digestione rallenta. È quindi importante mantenere un'alimentazione sana ed equilibrata.",
            sourceTitle: "Fonti",
            sourceBody: "Materiali del Centro scientifico di endocrinologia 'Rosmedtechnology' e del sito diabet-calc.ru. Programma 'Diabete & Dieta'."
        ),

        "pt": MemoContent(
            memoTitle: "Guia do Diabetes",
            memoDisclaimer1: "Este guia destina-se a ajudá-lo a aprender o máximo possível sobre o diabetes para controlar a sua doença. Não substitui a consulta com um especialista.",
            memoDisclaimer2: "Aqui encontrará material que o ajudará a controlar a sua doença de forma independente.",
            breadUnitTitle: "Unidade de Pão",
            breadUnitBody: "A insulinoterapia é a base que lhe permite alcançar um estilo de vida normal e prevenir complicações através de um controlo adequado da sua doença.",
            breadUnitHighlight: "1 unidade de pão = 10–12 g de carboidratos",
            insulinTitle: "Insulina",
            insulinBody: "No início do tratamento com insulina, geralmente é administrada 1 unidade de insulina de ação curta por unidade de pão (10 g de carboidratos).",
            insulinExample: "Exemplo: 2 maçãs pequenas → 2 unidades de insulina de ação curta",
            insulinNote: "As necessidades de insulina são estritamente individuais — discuta todas as questões com o seu especialista em diabetes.",
            highCarbTitle: "Alimentos que Elevam o Açúcar",
            highCarbIntro: "É necessário saber quais alimentos podem elevar os níveis de açúcar no sangue. Os alimentos ricos em carboidratos incluem:",
            highCarbItems: [
                "🍞 Todos os tipos de pão, arroz, massa, aveia e outros cereais",
                "🥔 Batatas, milho doce",
                "🥛 Leite e produtos lácteos líquidos",
                "🍎 Todos os tipos de fruta e fruta seca",
                "🧃 Glicose e sacarose em qualquer forma, bebidas açucaradas",
                "🍰 Produtos de padaria, chocolate, rebuçados",
                "🍯 Compota, marmelada, mel"
            ],
            carbOnlyTitle: "Apenas Carboidratos",
            carbOnlyBody: "Apenas os carboidratos podem elevar os níveis de açúcar no sangue. O consumo de gordura, proteína ou alimentos principalmente aquosos não aumenta o açúcar.",
            slowDigTitle: "Nutrição Equilibrada",
            slowDigBody: "Quando os carboidratos são consumidos juntamente com grandes quantidades de gordura ou fibra alimentar, a digestão abranda. Por isso, é importante manter uma alimentação saudável e equilibrada.",
            sourceTitle: "Fontes",
            sourceBody: "Materiais do Centro Científico de Endocrinologia 'Rosmedtechnology' e do site diabet-calc.ru. Programa 'Diabetes & Dieta'."
        ),

        "zh": MemoContent(
            memoTitle: "糖尿病指南",
            memoDisclaimer1: "本指南旨在帮助您尽可能多地了解糖尿病，以控制您的病情。它不能替代专科医生的咨询。",
            memoDisclaimer2: "这里包含帮助您自主管理疾病的资料。",
            breadUnitTitle: "面包单位",
            breadUnitBody: "胰岛素治疗是实现正常生活方式并通过适当控制病情预防并发症的基础。",
            breadUnitHighlight: "1 面包单位 = 10–12 克碳水化合物",
            insulinTitle: "胰岛素",
            insulinBody: "胰岛素治疗初期，通常每个面包单位（10克碳水化合物）注射1单位短效胰岛素。",
            insulinExample: "示例：2个小苹果 → 2单位短效胰岛素",
            insulinNote: "每个人的胰岛素需求各不相同——请与您的糖尿病专科医生讨论所有问题。",
            highCarbTitle: "升血糖食物",
            highCarbIntro: "您需要了解哪些食物会升高血糖。高碳水化合物食物包括：",
            highCarbItems: [
                "🍞 各种面包、米饭、面食、燕麦及其他谷物",
                "🥔 土豆、甜玉米",
                "🥛 牛奶及液态乳制品",
                "🍎 各种水果及干果",
                "🧃 任何形式的葡萄糖和蔗糖、含糖饮料",
                "🍰 烘焙食品、巧克力、糖果",
                "🍯 果酱、果冻、蜂蜜"
            ],
            carbOnlyTitle: "只有碳水化合物",
            carbOnlyBody: "只有碳水化合物才能升高血糖。摄入脂肪、蛋白质或主要含水的食物不会升高血糖。",
            slowDigTitle: "均衡营养",
            slowDigBody: "碳水化合物与大量脂肪或膳食纤维同时摄入时，消化会减慢。因此，保持健康均衡的饮食非常重要。",
            sourceTitle: "来源",
            sourceBody: "来自科学内分泌学中心《俄罗斯医学技术》和网站diabet-calc.ru的资料。项目《糖尿病与饮食》。"
        ),

        "ja": MemoContent(
            memoTitle: "糖尿病ガイド",
            memoDisclaimer1: "このガイドは、糖尿病についてできる限り多くのことを学び、病気を管理するためのものです。専門家への相談に代わるものではありません。",
            memoDisclaimer2: "ここには、病気を自分でコントロールするのに役立つ資料が含まれています。",
            breadUnitTitle: "パン単位",
            breadUnitBody: "インスリン療法は、病気を適切にコントロールすることで、できる限り正常な生活を実現し、合併症を予防するための基盤です。",
            breadUnitHighlight: "1パン単位 = 炭水化物10〜12g",
            insulinTitle: "インスリン",
            insulinBody: "インスリン治療の開始時は、通常パン単位（炭水化物10g）ごとに1単位の速効型インスリンを投与します。",
            insulinExample: "例：小さなりんご2個 → 速効型インスリン2単位",
            insulinNote: "インスリン必要量は人それぞれ異なります — 糖尿病専門医にすべて相談してください。",
            highCarbTitle: "血糖を上げる食品",
            highCarbIntro: "血糖値を上げる可能性のある食品を知る必要があります。炭水化物が多い食品には以下が含まれます：",
            highCarbItems: [
                "🍞 あらゆる種類のパン、米、パスタ、オートミール、その他の穀物",
                "🥔 ジャガイモ、スイートコーン",
                "🥛 牛乳および液体乳製品",
                "🍎 あらゆる種類の果物およびドライフルーツ",
                "🧃 あらゆる形態のグルコースとスクロース、砂糖入り飲料",
                "🍰 焼き菓子、チョコレート、キャンディ",
                "🍯 ジャム、マーマレード、はちみつ"
            ],
            carbOnlyTitle: "炭水化物だけ",
            carbOnlyBody: "血糖値を上げることができるのは炭水化物だけです。脂質、タンパク質、または主に水分を含む食品を摂取しても血糖値は上がりません。",
            slowDigTitle: "バランスの良い栄養",
            slowDigBody: "炭水化物を大量の脂質や食物繊維と一緒に摂取すると消化が遅くなります。そのため、健康的でバランスの取れた食事を維持することが大切です。",
            sourceTitle: "出典",
            sourceBody: "科学的内分泌センター「ロスメドテクノロジー」およびサイトdiabet-calc.ruの資料。プログラム「糖尿病と食事」。"
        ),

        "ko": MemoContent(
            memoTitle: "당뇨병 가이드",
            memoDisclaimer1: "이 가이드는 당뇨병에 대해 최대한 많이 알고 병을 관리하는 데 도움이 되도록 만들어졌습니다. 전문가 상담을 대체하지 않습니다.",
            memoDisclaimer2: "여기에는 스스로 질병을 관리하는 데 도움이 되는 자료가 포함되어 있습니다.",
            breadUnitTitle: "빵 단위",
            breadUnitBody: "인슐린 치료는 질병을 적절히 관리하여 가능한 한 정상적인 생활을 영위하고 합併症을 예방하는 기반입니다.",
            breadUnitHighlight: "1 빵 단위 = 탄수화물 10–12g",
            insulinTitle: "인슐린",
            insulinBody: "인슐린 치료 초기에는 보통 빵 단위(탄수화물 10g)당 속효성 인슐린 1단위를 투여합니다.",
            insulinExample: "예: 작은 사과 2개 → 속효성 인슐린 2단위",
            insulinNote: "인슐린 필요량은 사람마다 다릅니다 — 당뇨병 전문의와 모든 문제를 상담하세요.",
            highCarbTitle: "혈당을 올리는 식품",
            highCarbIntro: "혈당 수치를 높일 수 있는 식품을 알아야 합니다. 탄수화물이 많은 식품에는 다음이 포함됩니다:",
            highCarbItems: [
                "🍞 모든 종류의 빵, 쌀, 파스타, 오트밀 및 기타 곡물",
                "🥔 감자, 단옥수수",
                "🥛 우유 및 액상 유제품",
                "🍎 모든 종류의 과일 및 건과일",
                "🧃 모든 형태의 포도당과 자당, 설탕 함유 음료",
                "🍰 구운 식품, 초콜릿, 사탕",
                "🍯 잼, 마멀레이드, 꿀"
            ],
            carbOnlyTitle: "탄수화물만",
            carbOnlyBody: "혈당 수치를 높일 수 있는 것은 탄수화물뿐입니다. 지방, 단백질 또는 주로 물을 함유한 식품을 섭취해도 혈당이 오르지 않습니다.",
            slowDigTitle: "균형 잡힌 영양",
            slowDigBody: "탄수화물을 많은 양의 지방이나 식이섬유와 함께 섭취하면 소화가 느려집니다. 따라서 건강하고 균형 잡힌 식단을 유지하는 것이 중요합니다.",
            sourceTitle: "출처",
            sourceBody: "과학 내분비학 센터 'Rosmedtechnology' 및 사이트 diabet-calc.ru의 자료. 프로그램 '당뇨병과 식이요법'."
        ),

        "ar": MemoContent(
            memoTitle: "دليل السكري",
            memoDisclaimer1: "يهدف هذا الدليل إلى مساعدتك على معرفة أكبر قدر ممكن عن مرض السكري للتعامل مع حالتك. لا يُغني عن استشارة المختص.",
            memoDisclaimer2: "ستجد هنا مادة تساعدك على التحكم في مرضك باستقلالية.",
            breadUnitTitle: "وحدة الخبز",
            breadUnitBody: "العلاج بالأنسولين هو الأساس الذي يتيح لك تحقيق نمط حياة طبيعي ومنع المضاعفات من خلال التحكم المناسب في مرضك.",
            breadUnitHighlight: "1 وحدة خبز = 10–12 جرام من الكربوهيدرات",
            insulinTitle: "الأنسولين",
            insulinBody: "في بداية علاج الأنسولين، تُعطى عادةً وحدة واحدة من الأنسولين قصير المفعول لكل وحدة خبز (10 جرام كربوهيدرات).",
            insulinExample: "مثال: تفاحتان صغيرتان ← وحدتان من الأنسولين قصير المفعول",
            insulinNote: "احتياجات الأنسولين فردية بشكل صارم لكل شخص — ناقش جميع الأسئلة مع أخصائي السكري.",
            highCarbTitle: "الأطعمة التي ترفع السكر",
            highCarbIntro: "تحتاج إلى معرفة الأطعمة التي يمكنها رفع مستوى السكر في الدم. تشمل الأطعمة الغنية بالكربوهيدرات:",
            highCarbItems: [
                "🍞 جميع أنواع الخبز والأرز والمعكرونة ودقيق الشوفان والحبوب الأخرى",
                "🥔 البطاطس والذرة الحلوة",
                "🥛 الحليب ومنتجات الألبان السائلة",
                "🍎 جميع أنواع الفاكهة والفواكه المجففة",
                "🧃 الجلوكوز والسكروز بأي شكل والمشروبات السكرية",
                "🍰 المخبوزات والشوكولاتة والحلوى",
                "🍯 المربى والمارميلاد والعسل"
            ],
            carbOnlyTitle: "الكربوهيدرات فقط",
            carbOnlyBody: "الكربوهيدرات وحدها هي القادرة على رفع مستوى السكر في الدم. تناول الدهون أو البروتين أو الأطعمة التي تحتوي أساساً على الماء لا يرفع مستوى السكر.",
            slowDigTitle: "التغذية المتوازنة",
            slowDigBody: "عند تناول الكربوهيدرات مع كميات كبيرة من الدهون أو الألياف الغذائية، تتباطأ عملية الهضم. لذا من الضروري اتباع نظام غذائي صحي ومتوازن.",
            sourceTitle: "المصادر",
            sourceBody: "مواد من المركز العلمي للغدد الصماء 'روسميدتكنولوجي' وموقع diabet-calc.ru. برنامج 'السكري والغذاء'."
        ),

        "tr": MemoContent(
            memoTitle: "Diyabet Rehberi",
            memoDisclaimer1: "Bu rehber, hastalığınızla başa çıkabilmek için diyabet hakkında olabildiğince fazla bilgi edinmenize yardımcı olmak amacıyla hazırlanmıştır. Uzman konsültasyonunun yerini tutmaz.",
            memoDisclaimer2: "Burada hastalığınızı bağımsız olarak kontrol etmenize yardımcı olacak materyaller bulunmaktadır.",
            breadUnitTitle: "Ekmek Birimi",
            breadUnitBody: "İnsülin tedavisi, hastalığınızın uygun kontrolü ile mümkün olduğunca normal bir yaşam sürdürmenizi ve komplikasyonları önlemenizi sağlayan temeldir.",
            breadUnitHighlight: "1 ekmek birimi = 10–12 g karbonhidrat",
            insulinTitle: "İnsülin",
            insulinBody: "İnsülin tedavisinin başlangıcında genellikle her ekmek birimi (10 g karbonhidrat) için 1 birim kısa etkili insülin verilir.",
            insulinExample: "Örnek: 2 küçük elma → 2 birim kısa etkili insülin",
            insulinNote: "İnsülin ihtiyacı her kişi için kesinlikle bireyseldir — tüm soruları diyabet uzmanınızla görüşün.",
            highCarbTitle: "Kan Şekerini Yükselten Besinler",
            highCarbIntro: "Kan şekeri düzeyini yükseltebilecek besinleri bilmeniz gerekir. Yüksek karbonhidratlı besinler şunları içerir:",
            highCarbItems: [
                "🍞 Her türlü ekmek, pirinç, makarna, yulaf ezmesi ve diğer tahıllar",
                "🥔 Patates, tatlı mısır",
                "🥛 Süt ve sıvı süt ürünleri",
                "🍎 Her türlü meyve ve kuru meyveler",
                "🧃 Her türlü glukoz ve sakkaroz, şekerli içecekler",
                "🍰 Unlu mamuller, çikolata, şekerlemeler",
                "🍯 Reçel, marmelat, bal"
            ],
            carbOnlyTitle: "Yalnızca Karbonhidratlar",
            carbOnlyBody: "Kan şekerini yalnızca karbonhidratlar yükseltebilir. Yağ, protein veya ağırlıklı olarak su içeren besinlerin tüketimi kan şekerini artırmaz.",
            slowDigTitle: "Dengeli Beslenme",
            slowDigBody: "Karbonhidratlar çok miktarda yağ veya diyet lifiyle birlikte tüketildiğinde sindirim yavaşlar. Bu nedenle sağlıklı ve dengeli bir beslenme düzeni sürdürmek önemlidir.",
            sourceTitle: "Kaynaklar",
            sourceBody: "'Rosmedtechnology' Bilimsel Endokrinoloji Merkezi ve diabet-calc.ru sitesinin materyalleri. 'Diyabet ve Diyet' programı."
        ),

        "pl": MemoContent(
            memoTitle: "Poradnik o Cukrzycy",
            memoDisclaimer1: "Ten poradnik ma na celu pomóc Ci dowiedzieć się jak najwięcej o cukrzycy, aby poradzić sobie z chorobą. Nie zastępuje konsultacji ze specjalistą.",
            memoDisclaimer2: "Znajdziesz tu materiały, które pomogą Ci samodzielnie kontrolować chorobę.",
            breadUnitTitle: "Jednostka Chleba",
            breadUnitBody: "Insulinoterapia jest fundamentem, który pozwala prowadzić możliwie normalny tryb życia i zapobiegać powikłaniom poprzez właściwą kontrolę choroby.",
            breadUnitHighlight: "1 jednostka chleba = 10–12 g węglowodanów",
            insulinTitle: "Insulina",
            insulinBody: "Na początku leczenia insuliną zazwyczaj podaje się 1 jednostkę insuliny krótkodziałającej na każdą jednostkę chleba (10 g węglowodanów).",
            insulinExample: "Przykład: 2 małe jabłka → 2 jednostki insuliny krótkodziałającej",
            insulinNote: "Zapotrzebowanie na insulinę jest ściśle indywidualne — omów wszystkie kwestie ze specjalistą ds. cukrzycy.",
            highCarbTitle: "Produkty Podnoszące Cukier",
            highCarbIntro: "Musisz wiedzieć, które produkty mogą podnosić poziom cukru we krwi. Produkty o wysokiej zawartości węglowodanów to:",
            highCarbItems: [
                "🍞 Wszelkie rodzaje chleba, ryż, makaron, płatki owsiane i inne zboża",
                "🥔 Ziemniaki, kukurydza słodka",
                "🥛 Mleko i płynne produkty mleczne",
                "🍎 Wszelkie rodzaje owoców i suszone owoce",
                "🧃 Glukoza i sacharoza w dowolnej formie, napoje słodzone",
                "🍰 Wyroby cukiernicze, czekolada, cukierki",
                "🍯 Dżem, marmolada, miód"
            ],
            carbOnlyTitle: "Tylko Węglowodany",
            carbOnlyBody: "Tylko węglowodany mogą podnosić poziom cukru we krwi. Spożywanie tłuszczu, białka lub produktów zawierających głównie wodę nie zwiększa poziomu cukru.",
            slowDigTitle: "Zbilansowane Odżywianie",
            slowDigBody: "Spożywanie węglowodanów jednocześnie z dużą ilością tłuszczu lub błonnika pokarmowego spowalnia trawienie. Dlatego ważne jest utrzymanie zdrowej i zbilansowanej diety.",
            sourceTitle: "Źródła",
            sourceBody: "Materiały Naukowego Centrum Endokrynologii 'Rosmedtechnology' i strony diabet-calc.ru. Program 'Cukrzyca i Dieta'."
        ),

        "uk": MemoContent(
            memoTitle: "Пам'ятка з Діабету",
            memoDisclaimer1: "Ця пам'ятка покликана допомогти Вам якомога більше дізнатися про діабет, щоб впоратися з Вашим захворюванням. Це не означає, що вона може замінити консультацію у фахівця.",
            memoDisclaimer2: "Тут міститься матеріал, який допоможе Вам самостійно контролювати захворювання.",
            breadUnitTitle: "Хлібна Одиниця",
            breadUnitBody: "Введення інсуліну є тією основою, яка дозволяє досягти нормального способу життя та запобігти розвитку ускладнень, забезпечуючи належний контроль захворювання.",
            breadUnitHighlight: "1 хлібна одиниця = 10–12 г вуглеводів",
            insulinTitle: "Інсулін",
            insulinBody: "Зазвичай на початку лікування інсуліном на кожну хлібну одиницю (10 г вуглеводів) вводиться 1 одиниця інсуліну короткої дії.",
            insulinExample: "Приклад: 2 невеликих яблука → 2 одиниці інсуліну короткої дії",
            insulinNote: "У кожної людини потреби в інсуліні суворо індивідуальні — обговоріть усі питання зі спеціалістом з діабету.",
            highCarbTitle: "Продукти, що Підвищують Цукор",
            highCarbIntro: "Необхідно знати, які продукти можуть викликати підвищення рівня цукру в крові. До продуктів з високим вмістом вуглеводів відносяться:",
            highCarbItems: [
                "🍞 Усі сорти хліба, рис, макаронні вироби, вівсяні пластівці та інші крупи",
                "🥔 Картопля, солодка кукурудза",
                "🥛 Молоко та рідкі молочні продукти",
                "🍎 Усі види фруктів, а також сухофрукти",
                "🧃 Глюкоза і сахароза в будь-якій формі, напої, що містять цукор",
                "🍰 Випічка, шоколад, цукерки",
                "🍯 Джем, мармелад, мед"
            ],
            carbOnlyTitle: "Тільки Вуглеводи",
            carbOnlyBody: "Тільки вуглеводи здатні викликати підвищення рівня цукру в крові. При споживанні жиру, білка або продуктів, що містять переважно воду, рівень цукру в крові не збільшується.",
            slowDigTitle: "Збалансоване Харчування",
            slowDigBody: "При споживанні вуглеводів одночасно з великою кількістю жирів або харчових волокон травлення сповільнюється. Тому необхідно дотримуватися здорового, збалансованого харчування.",
            sourceTitle: "Джерела",
            sourceBody: "Матеріали наукового ендокринологічного центру «Росмедтехнологія» та частково сайту diabet-calc.ru. Програма «Діабет і дієта»."
        ),

        "nl": MemoContent(
            memoTitle: "Diabetesgids",
            memoDisclaimer1: "Deze gids is bedoeld om u zo veel mogelijk te leren over diabetes om uw ziekte te beheersen. Het vervangt geen consultatie bij een specialist.",
            memoDisclaimer2: "Hier vindt u materiaal waarmee u uw ziekte zelfstandig kunt controleren.",
            breadUnitTitle: "Brood Eenheid",
            breadUnitBody: "Insulinetherapie is de basis waarmee u een normaal leven kunt leiden en complicaties kunt voorkomen door uw ziekte goed te beheersen.",
            breadUnitHighlight: "1 brood eenheid = 10–12 g koolhydraten",
            insulinTitle: "Insuline",
            insulinBody: "Bij het begin van insulinebehandeling wordt meestal 1 eenheid kortwerkende insuline per brood eenheid (10 g koolhydraten) toegediend.",
            insulinExample: "Voorbeeld: 2 kleine appels → 2 eenheden kortwerkende insuline",
            insulinNote: "De insulinebehoefte is strikt individueel — bespreek alle vragen met uw diabetesspecialist.",
            highCarbTitle: "Voedsel dat Bloedsuiker Verhoogt",
            highCarbIntro: "U moet weten welke voedingsmiddelen de bloedsuikerspiegel kunnen verhogen. Koolhydraatrijke voedingsmiddelen omvatten:",
            highCarbItems: [
                "🍞 Alle soorten brood, rijst, pasta, havermout en andere granen",
                "🥔 Aardappelen, zoete maïs",
                "🥛 Melk en vloeibare zuivelproducten",
                "🍎 Alle soorten fruit en gedroogd fruit",
                "🧃 Glucose en sucrose in welke vorm dan ook, suikerhoudende dranken",
                "🍰 Bakwaren, chocolade, snoep",
                "🍯 Jam, marmelade, honing"
            ],
            carbOnlyTitle: "Alleen Koolhydraten",
            carbOnlyBody: "Alleen koolhydraten kunnen de bloedsuikerspiegel verhogen. Het consumeren van vet, eiwit of voedingsmiddelen die voornamelijk water bevatten, verhoogt de bloedsuiker niet.",
            slowDigTitle: "Evenwichtige Voeding",
            slowDigBody: "Wanneer koolhydraten worden geconsumeerd met grote hoeveelheden vet of voedingsvezels, vertraagt de spijsvertering. Daarom is het belangrijk een gezond en evenwichtig dieet te volgen.",
            sourceTitle: "Bronnen",
            sourceBody: "Materialen van het Wetenschappelijk Endocrinologisch Centrum 'Rosmedtechnology' en de website diabet-calc.ru. Programma 'Diabetes & Dieet'."
        ),

        "sv": MemoContent(
            memoTitle: "Diabetesguide",
            memoDisclaimer1: "Den här guiden är avsedd att hjälpa dig att lära dig så mycket som möjligt om diabetes för att hantera din sjukdom. Den ersätter inte konsultation med en specialist.",
            memoDisclaimer2: "Här hittar du material som hjälper dig att kontrollera din sjukdom självständigt.",
            breadUnitTitle: "Brödenhet",
            breadUnitBody: "Insulinbehandling är grunden som gör att du kan uppnå ett normalt liv och förebygga komplikationer genom att kontrollera din sjukdom ordentligt.",
            breadUnitHighlight: "1 brödenhet = 10–12 g kolhydrater",
            insulinTitle: "Insulin",
            insulinBody: "I början av insulinbehandlingen ges vanligtvis 1 enhet kortverkande insulin per brödenhet (10 g kolhydrater).",
            insulinExample: "Exempel: 2 små äpplen → 2 enheter kortverkande insulin",
            insulinNote: "Insulinbehovet är strikt individuellt — diskutera alla frågor med din diabetesspecialist.",
            highCarbTitle: "Livsmedel som Höjer Blodsockret",
            highCarbIntro: "Du behöver veta vilka livsmedel som kan höja blodsockernivåerna. Kolhydratrika livsmedel inkluderar:",
            highCarbItems: [
                "🍞 Alla typer av bröd, ris, pasta, havregryn och andra spannmål",
                "🥔 Potatis, sockermajs",
                "🥛 Mjölk och flytande mejeriprodukter",
                "🍎 Alla typer av frukt och torkad frukt",
                "🧃 Glukos och sackaros i alla former, sockerhaltiga drycker",
                "🍰 Bakverk, choklad, godis",
                "🍯 Sylt, marmelad, honung"
            ],
            carbOnlyTitle: "Bara Kolhydrater",
            carbOnlyBody: "Bara kolhydrater kan höja blodsockernivåerna. Att konsumera fett, protein eller livsmedel som huvudsakligen innehåller vatten höjer inte blodsockret.",
            slowDigTitle: "Balanserad Kost",
            slowDigBody: "När kolhydrater intas tillsammans med stora mängder fett eller kostfibrer bromsas matsmältningen. Därför är det viktigt att hålla en hälsosam och balanserad kost.",
            sourceTitle: "Källor",
            sourceBody: "Material från det vetenskapliga endokrinologicentret 'Rosmedtechnology' och webbplatsen diabet-calc.ru. Program 'Diabetes & Kost'."
        ),

        "hi": MemoContent(
            memoTitle: "मधुमेह गाइड",
            memoDisclaimer1: "यह गाइड आपको मधुमेह के बारे में जितना संभव हो सके जानने और अपनी बीमारी से निपटने में मदद करने के लिए बनाई गई है। यह किसी विशेषज्ञ से परामर्श की जगह नहीं लेती।",
            memoDisclaimer2: "यहाँ ऐसी सामग्री है जो आपको स्वतंत्र रूप से रोग को नियंत्रित करने में मदद करेगी।",
            breadUnitTitle: "ब्रेड यूनिट",
            breadUnitBody: "इंसुलिन थेरेपी वह आधार है जो आपको यथासंभव सामान्य जीवन जीने और रोग के उचित नियंत्रण से जटिलताओं को रोकने में सक्षम बनाती है।",
            breadUnitHighlight: "1 ब्रेड यूनिट = 10–12 ग्राम कार्बोहाइड्रेट",
            insulinTitle: "इंसुलिन",
            insulinBody: "इंसुलिन उपचार की शुरुआत में, आमतौर पर प्रत्येक ब्रेड यूनिट (10 ग्राम कार्बोहाइड्रेट) के लिए 1 यूनिट शॉर्ट-एक्टिंग इंसुलिन दी जाती है।",
            insulinExample: "उदाहरण: 2 छोटे सेब → 2 यूनिट शॉर्ट-एक्टिंग इंसुलिन",
            insulinNote: "इंसुलिन की जरूरत हर व्यक्ति के लिए अलग होती है — अपने मधुमेह विशेषज्ञ से सभी प्रश्न चर्चा करें।",
            highCarbTitle: "रक्त शर्करा बढ़ाने वाले खाद्य पदार्थ",
            highCarbIntro: "आपको यह जानना होगा कि कौन से खाद्य पदार्थ रक्त शर्करा के स्तर को बढ़ा सकते हैं। उच्च कार्बोहाइड्रेट खाद्य पदार्थों में शामिल हैं:",
            highCarbItems: [
                "🍞 सभी प्रकार की रोटी, चावल, पास्ता, दलिया और अन्य अनाज",
                "🥔 आलू, मीठी मकई",
                "🥛 दूध और तरल डेयरी उत्पाद",
                "🍎 सभी प्रकार के फल और सूखे मेवे",
                "🧃 किसी भी रूप में ग्लूकोज और सुक्रोज, चीनी युक्त पेय",
                "🍰 बेक किए गए सामान, चॉकलेट, कैंडी",
                "🍯 जैम, मार्मलेड, शहद"
            ],
            carbOnlyTitle: "केवल कार्बोहाइड्रेट",
            carbOnlyBody: "केवल कार्बोहाइड्रेट ही रक्त शर्करा के स्तर को बढ़ा सकते हैं। वसा, प्रोटीन या मुख्य रूप से पानी युक्त खाद्य पदार्थों के सेवन से रक्त शर्करा नहीं बढ़ती।",
            slowDigTitle: "संतुलित पोषण",
            slowDigBody: "जब कार्बोहाइड्रेट को अधिक मात्रा में वसा या आहार फाइबर के साथ खाया जाता है, तो पाचन धीमा हो जाता है। इसलिए स्वस्थ और संतुलित आहार बनाए रखना महत्वपूर्ण है।",
            sourceTitle: "स्रोत",
            sourceBody: "वैज्ञानिक एंडोक्रिनोलॉजी केंद्र 'Rosmedtechnology' और साइट diabet-calc.ru की सामग्री। कार्यक्रम 'मधुमेह और आहार'।"
        ),

        "el": MemoContent(
            memoTitle: "Οδηγός Διαβήτη",
            memoDisclaimer1: "Αυτός ο οδηγός έχει σκοπό να σας βοηθήσει να μάθετε όσο το δυνατόν περισσότερα για τον διαβήτη για να αντιμετωπίσετε την ασθένειά σας. Δεν αντικαθιστά τη συμβουλή ειδικού.",
            memoDisclaimer2: "Εδώ θα βρείτε υλικό που θα σας βοηθήσει να ελέγξετε την ασθένειά σας ανεξάρτητα.",
            breadUnitTitle: "Μονάδα Ψωμιού",
            breadUnitBody: "Η ινσουλινοθεραπεία είναι η βάση που σας επιτρέπει να επιτύχετε έναν φυσιολογικό τρόπο ζωής και να αποτρέψετε επιπλοκές μέσω κατάλληλου ελέγχου της ασθένειάς σας.",
            breadUnitHighlight: "1 μονάδα ψωμιού = 10–12 γρ υδατανθράκων",
            insulinTitle: "Ινσουλίνη",
            insulinBody: "Στην αρχή της θεραπείας με ινσουλίνη, συνήθως χορηγείται 1 μονάδα βραχείας δράσης ινσουλίνης ανά μονάδα ψωμιού (10 γρ υδατανθράκων).",
            insulinExample: "Παράδειγμα: 2 μικρά μήλα → 2 μονάδες βραχείας ινσουλίνης",
            insulinNote: "Οι ανάγκες σε ινσουλίνη είναι αυστηρά ατομικές — συζητήστε όλα τα ζητήματα με τον ειδικό διαβήτη σας.",
            highCarbTitle: "Τρόφιμα που Ανεβάζουν το Σάκχαρο",
            highCarbIntro: "Πρέπει να γνωρίζετε ποια τρόφιμα μπορούν να ανεβάσουν τα επίπεδα σακχάρου στο αίμα. Τρόφιμα πλούσια σε υδατάνθρακες περιλαμβάνουν:",
            highCarbItems: [
                "🍞 Όλοι οι τύποι ψωμιού, ρύζι, ζυμαρικά, βρώμη και άλλα δημητριακά",
                "🥔 Πατάτες, γλυκό καλαμπόκι",
                "🥛 Γάλα και υγρά γαλακτοκομικά προϊόντα",
                "🍎 Όλοι οι τύποι φρούτων και αποξηραμένα φρούτα",
                "🧃 Γλυκόζη και σακχαρόζη σε οποιαδήποτε μορφή, ζαχαρούχα ποτά",
                "🍰 Αρτοσκευάσματα, σοκολάτα, καραμέλες",
                "🍯 Μαρμελάδα, κονφιτούρα, μέλι"
            ],
            carbOnlyTitle: "Μόνο Υδατάνθρακες",
            carbOnlyBody: "Μόνο οι υδατάνθρακες μπορούν να ανεβάσουν τα επίπεδα σακχάρου στο αίμα. Η κατανάλωση λίπους, πρωτεΐνης ή τροφίμων που περιέχουν κυρίως νερό δεν αυξάνει το σάκχαρο.",
            slowDigTitle: "Ισορροπημένη Διατροφή",
            slowDigBody: "Όταν οι υδατάνθρακες καταναλώνονται μαζί με μεγάλες ποσότητες λίπους ή διαιτητικών ινών, η πέψη επιβραδύνεται. Γι' αυτό είναι σημαντικό να διατηρείτε μια υγιή και ισορροπημένη διατροφή.",
            sourceTitle: "Πηγές",
            sourceBody: "Υλικά από το Επιστημονικό Κέντρο Ενδοκρινολογίας 'Rosmedtechnology' και τον ιστότοπο diabet-calc.ru. Πρόγραμμα 'Διαβήτης και Διατροφή'."
        ),

        "cs": MemoContent(
            memoTitle: "Průvodce Diabetem",
            memoDisclaimer1: "Tento průvodce má za cíl pomoci vám dozvědět se co nejvíce o cukrovce, abyste se s ní dokázali vyrovnat. Nenahrazuje konzultaci se specialistou.",
            memoDisclaimer2: "Zde najdete materiály, které vám pomohou nemoc samostatně kontrolovat.",
            breadUnitTitle: "Chlebová Jednotka",
            breadUnitBody: "Inzulinová terapie je základem, který vám umožňuje dosáhnout co nejnormálnějšího životního stylu a předcházet komplikacím prostřednictvím správné kontroly nemoci.",
            breadUnitHighlight: "1 chlebová jednotka = 10–12 g sacharidů",
            insulinTitle: "Inzulin",
            insulinBody: "Na začátku léčby inzulinem se obvykle podává 1 jednotka krátkodobě působícího inzulinu na každou chlebovou jednotku (10 g sacharidů).",
            insulinExample: "Příklad: 2 malá jablka → 2 jednotky krátkodobě působícího inzulinu",
            insulinNote: "Potřeba inzulinu je přísně individuální — prokonzultujte všechny otázky se svým diabetologem.",
            highCarbTitle: "Potraviny Zvyšující Cukr",
            highCarbIntro: "Musíte vědět, které potraviny mohou zvyšovat hladinu cukru v krvi. Potraviny s vysokým obsahem sacharidů zahrnují:",
            highCarbItems: [
                "🍞 Všechny druhy chleba, rýže, těstoviny, ovesné vločky a jiné obiloviny",
                "🥔 Brambory, kukuřice cukrová",
                "🥛 Mléko a tekuté mléčné výrobky",
                "🍎 Všechny druhy ovoce a sušené ovoce",
                "🧃 Glukóza a sacharóza v jakékoliv formě, slazené nápoje",
                "🍰 Pečivo, čokoláda, cukrovinky",
                "🍯 Džem, marmeláda, med"
            ],
            carbOnlyTitle: "Pouze Sacharidy",
            carbOnlyBody: "Pouze sacharidy mohou zvyšovat hladinu cukru v krvi. Konzumace tuků, bílkovin nebo potravin obsahujících převážně vodu hladinu cukru nezvyšuje.",
            slowDigTitle: "Vyvážená Výživa",
            slowDigBody: "Když se sacharidy konzumují současně s velkým množstvím tuků nebo vlákniny, trávení se zpomaluje. Proto je důležité dodržovat zdravou a vyváženou stravu.",
            sourceTitle: "Zdroje",
            sourceBody: "Materiály Vědeckého endokrinologického centra 'Rosmedtechnology' a webu diabet-calc.ru. Program 'Cukrovka a dieta'."
        )
    ]
    // swiftlint:enable line_length
}
