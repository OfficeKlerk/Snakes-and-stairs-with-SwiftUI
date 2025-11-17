import SwiftUI

//вьюшка для сохраненных игр
struct SavedGamesView: View {
    @State private var results: [GameResult] = []               //сохраненные игры
    let language: String;                                       //язык
        
    private let savedGamesKey = "savedGames"                    //ключ для UserDefaults
    private let savedGamesTexts: [String: SavedGamesTexts] = [  //словарь для вывода текста с разными языками
        "Русский": SavedGamesTexts(
            title: "Предыдущие игры",
            empty: "Сохранённых игр пока нет",
            winnerPrefix: "Победил игрок",
            players: "Игроков",
            snakes: "Змей",
            stairs: "Лестниц"
        ),

        "English": SavedGamesTexts(
            title: "Previous games",
            empty: "No saved games yet",
            winnerPrefix: "Player",
            players: "Players",
            snakes: "Snakes",
            stairs: "Ladders"
        ),

        "Deutsch": SavedGamesTexts(
            title: "Frühere Spiele",
            empty: "Noch keine gespeicherten Spiele",
            winnerPrefix: "Spieler",
            players: "Spieler",
            snakes: "Schlangen",
            stairs: "Leitern"
        ),

        "Español": SavedGamesTexts(
            title: "Partidas anteriores",
            empty: "Todavía no hay partidas guardadas",
            winnerPrefix: "Jugador",
            players: "Jugadores",
            snakes: "Serpientes",
            stairs: "Escaleras"
        ),

        "Français": SavedGamesTexts(
            title: "Parties précédentes",
            empty: "Aucune partie enregistrée pour le moment",
            winnerPrefix: "Joueur",
            players: "Joueurs",
            snakes: "Serpents",
            stairs: "Échelles"
        ),

        "Italiano": SavedGamesTexts(
            title: "Partite precedenti",
            empty: "Nessuna partita salvata",
            winnerPrefix: "Giocatore",
            players: "Giocatori",
            snakes: "Serpenti",
            stairs: "Scale"
        ),

        "Português": SavedGamesTexts(
            title: "Jogos anteriores",
            empty: "Ainda não há jogos salvos",
            winnerPrefix: "Jogador",
            players: "Jogadores",
            snakes: "Cobras",
            stairs: "Escadas"
        ),

        "中文": SavedGamesTexts(
            title: "历史对局",
            empty: "还没有保存的对局",
            winnerPrefix: "玩家",
            players: "玩家数",
            snakes: "蛇",
            stairs: "梯子"
        ),

        "日本語": SavedGamesTexts(
            title: "過去のゲーム",
            empty: "保存されたゲームはまだありません",
            winnerPrefix: "プレイヤー",
            players: "プレイヤー数",
            snakes: "ヘビ",
            stairs: "はしご"
        ),

        "한국어": SavedGamesTexts(
            title: "이전 게임",
            empty: "저장된 게임이 아직 없습니다",
            winnerPrefix: "플레이어",
            players: "플레이어 수",
            snakes: "뱀",
            stairs: "사다리"
        )
    ]
    
    var body: some View {
        ZStack{
            //задний фон
            LinearGradient(gradient: Gradient(colors: [.orange, .white]), startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea(edges: .all)
            
            //основной контент
            VStack {
                //если ничего нет
                if results.isEmpty {
                    //"Нет сохраненных игр"
                    Text(savedGamesTexts[language]!.empty)
                        .font(.headline)
                        .foregroundColor(.secondary)
                        .padding()
                    Spacer()
                }  //если есть
                else {
                    List(results.reversed()) { result in    //последние сверху
                        VStack(alignment: .leading, spacing: 4) {
                            //строка с датой
                            Text(dateString(from: result.date, language: language))
                                .font(.subheadline)
                                .foregroundColor(.secondary)

                            //кто победил
                            Text(savedGamesTexts[language]!.winnerPrefix + " \(result.winnerIndex + 1)")
                                .font(.headline)

                            //детали
                            Text(savedGamesTexts[language]!.players + ": \(result.playersCount), " + savedGamesTexts[language]!.snakes + ": \(result.snakesCount), " + savedGamesTexts[language]!.stairs + ": \(result.stairsCount)")
                                .font(.subheadline)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle(savedGamesTexts[language]!.title)
            .navigationBarTitleDisplayMode(.inline)
            .onAppear(perform: loadResults)
        }
        }

    //загрузка из UserDefaults
    private func loadResults() {
        let defaults = UserDefaults.standard
        guard let data = defaults.data(forKey: savedGamesKey) else {
            results = []
            return
        }

        if let decoded = try? JSONDecoder().decode([GameResult].self, from: data) {
            results = decoded
        } else {
            results = []
        }
    }
    
    //ф-я возвращает локальный индентификатор даты и времени в зависимости от языка
    private func localeIdentifier(for language: String) -> String {
        switch language {
        case "Русский":   return "ru_RU"
        case "English":   return "en_US"
        case "Deutsch":   return "de_DE"
        case "Español":   return "es_ES"
        case "Français":  return "fr_FR"
        case "Italiano":  return "it_IT"
        case "Português": return "pt_PT"
        case "中文":       return "zh_CN"
        case "日本語":      return "ja_JP"
        case "한국어":      return "ko_KR"
        default:          return Locale.current.identifier   //запасной вариант
        }
    }
    
    //форматирование даты
    private func dateString(from date: Date, language: String) -> String {
        let formatter = DateFormatter()
        let localeId = localeIdentifier(for: language)
        formatter.locale = Locale(identifier: localeId)

        formatter.dateStyle = .medium
        formatter.timeStyle = .short

        return formatter.string(from: date)
    }
}

struct SavedGamesTexts {
    var title: String        // заголовок экрана
    var empty: String        // когда игр нет
    var winnerPrefix: String // "Победил игрок"/"Player"
    var players: String      // "Игроков"/"Players"
    var snakes: String       // "Змей"/"Snakes"
    var stairs: String       // "Лестниц"/"Ladders"
}
