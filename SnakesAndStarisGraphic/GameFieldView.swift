import SwiftUI
import Foundation

//игровое поле
struct GameFieldView: View {
    let size: Int = 5       //размер 5х5
    let playersCount: Int   //кол-во игроков
    let snakesCount: Int    //кол-во змей
    let stairsCount: Int    //кол-во лестниц
    let language: String    //язык
    
    private let savedGamesKey = "savedGames"                 //ключ для UserDefaults
    private let gameFieldTexts: [String: GameFieldTexts] = [ //словарь: ключ - язык, значение - структура GameFieldTexts
        "Русский": GameFieldTexts(
            winner: "Победил игрок",
            restart: "Начать игру заново",
            playerTurn: "Ход игрока",
            rolledNumber: "Выпало число",
            move: "Походить",
            title: "Игровое поле"
        ),

        "English": GameFieldTexts(
            winner: "Player",
            restart: "Restart game",
            playerTurn: "Player's turn",
            rolledNumber: "Rolled number",
            move: "Move",
            title: "Game board"
        ),

        "Deutsch": GameFieldTexts(
            winner: "Spieler",
            restart: "Spiel neu starten",
            playerTurn: "Spieler ist am Zug",
            rolledNumber: "Gewürfelte Zahl",
            move: "Zug machen",
            title: "Spielfeld"
        ),

        "Español": GameFieldTexts(
            winner: "Jugador",
            restart: "Empezar de nuevo",
            playerTurn: "Turno del jugador",
            rolledNumber: "Ha salido el número",
            move: "Jugar",
            title: "Tablero de juego"
        ),

        "Français": GameFieldTexts(
            winner: "Joueur",
            restart: "Recommencer la partie",
            playerTurn: "Tour du joueur",
            rolledNumber: "Nombre obtenu",
            move: "Jouer",
            title: "Plateau de jeu"
        ),

        "Italiano": GameFieldTexts(
            winner: "Giocatore",
            restart: "Ricomincia la partita",
            playerTurn: "Turno del giocatore",
            rolledNumber: "Numero uscito",
            move: "Muovere",
            title: "Tabellone di gioco"
        ),

        "Português": GameFieldTexts(
            winner: "Jogador",
            restart: "Recomeçar o jogo",
            playerTurn: "Vez do jogador",
            rolledNumber: "Número sorteado",
            move: "Jogar",
            title: "Tabuleiro do jogo"
        ),

        "中文": GameFieldTexts(
            winner: "玩家",
            restart: "重新开始游戏",
            playerTurn: "玩家回合",
            rolledNumber: "掷出的点数",
            move: "行动",
            title: "游戏棋盘"
        ),

        "日本語": GameFieldTexts(
            winner: "プレイヤー",
            restart: "ゲームをやり直す",
            playerTurn: "プレイヤーのターン",
            rolledNumber: "出た目",
            move: "進む",
            title: "ゲームボード"
        ),

        "한국어": GameFieldTexts(
            winner: "플레이어",
            restart: "게임 다시 시작",
            playerTurn: "플레이어 차례",
            rolledNumber: "나온 숫자",
            move: "이동",
            title: "게임 보드"
        )
    ]

    //логика взята из ДЗ1
    @State private var board: [[String]] = []                  //игровое поле
    @State private var snakePositions: [String: [Int]] = [:]   //словари с позициями змей
    @State private var stairPositions: [String: [Int]] = [:]   //словари с позициями лестниц
    @State private var playersPositions: [[Int]] = []          //позиции игроков
    @State private var currentPlayer: Int = 0                  //игрок, который сейчас ходит
    @State private var lastRoll: Int? = nil                    //последний бросок(для отрисовки на экране)
    @State private var winner: Int? = nil                      //победитель

    var body: some View {
        GeometryReader { geo in
            let fullWidth = geo.size.width            //ширина экрана
            let cellSize = fullWidth / CGFloat(size)  //размер клетки
            
            ZStack{
                //задний фон
                LinearGradient(gradient: Gradient(colors: [.orange, .white]), startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea(edges: .all)
                
                //основной стек
                VStack(spacing: 0) {
                    //игровое поле
                    VStack(spacing: 0) {
                        ForEach(0..<size, id: \.self) { row in
                            HStack(spacing: 0) {
                                ForEach(0..<size, id: \.self) { col in
                                    cellView(row: row, col: col, cellSize: cellSize) //рисуем клетку
                                }
                            }
                        }
                    }
                    .frame(width: fullWidth)
                    .overlay(
                        playerTokensLayer(cellSize: cellSize) //рисуем кружки, обозначающие игроков
                    )

                    //панель снизу
                    VStack(alignment: .center, spacing: 8) {
                        if let winner = winner {
                            //победитель
                            Text(gameFieldTexts[language]!.winner + " \(winner + 1)")
                                .font(.title2.bold())
                            
                            //кнопка "начать заново"
                            Button(action: {setupGame()}) {
                                Text(gameFieldTexts[language]!.restart)
                                    .font(.system(size: 22, weight: .semibold))
                                    .foregroundColor(.black)
                                    .padding(.vertical, 10)
                                    .padding(.horizontal, 20)
                                    .background(
                                        RoundedRectangle(cornerRadius: 10)
                                            .fill(Color.white)
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color.black, lineWidth: 2)
                                    )
                                    .shadow(color: .black.opacity(0.2), radius: 4, x: 2, y: 2)
                            }
                            .buttonStyle(.plain)

                        }  //если победителя нет
                        else {
                            //ход игрока
                            Text(gameFieldTexts[language]!.playerTurn + " \(currentPlayer + 1):")
                                .font(.title2.bold())
                            
                            //число, которое выпало
                            if let lastRoll = lastRoll {
                                Text(gameFieldTexts[language]!.rolledNumber + ": \(lastRoll)")
                            }

                            //кнопка хода
                            Button(action: rollDice) {
                                Text(gameFieldTexts[language]!.move)
                                    .font(.system(size: 22, weight: .semibold))
                                    .foregroundColor(.black)
                                    .padding(.vertical, 10)
                                    .padding(.horizontal, 20)
                                    .background(
                                        RoundedRectangle(cornerRadius: 10)
                                            .fill(Color.white)
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color.black, lineWidth: 2)
                                    )
                                    .shadow(color: .black.opacity(0.2), radius: 4, x: 2, y: 2)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                    .padding()
                }
                .onAppear {
                    if board.isEmpty {
                        setupGame()
                    }
                }
            }
        }
        .navigationTitle(gameFieldTexts[language]!.title)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    
    //ф-я отрисовывает клетку
    private func cellView(row: Int, col: Int, cellSize: CGFloat) -> some View {
        let symbol = (board.indices.contains(row) && board[row].indices.contains(col)) ?
            board[row][col] : "*"

        return ZStack {
            Rectangle()
                .fill(((row * size + col) % 2 == 0) ? Color.orange.opacity(0.9) : Color.white)
                .frame(width: cellSize, height: cellSize)
                .overlay(
                    Rectangle().stroke(Color.black.opacity(0.7), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.3), radius: 3, x: 2, y: 2)

            if symbol != "*" {
                Text(symbol)
                    .font(.system(size: cellSize * 0.4))
            }
        }
    }

    //ф-я возвращает цвет для конкретного игрока
    private func playerColor(_ index: Int) -> Color {
        let colors: [Color] = [.red, .blue, .green, .purple, .pink, .yellow, .brown, .cyan]
        return colors[index % colors.count]
    }

    //функция обнуляет данные игры
    private func setupGame() {
        board = Array(repeating: Array(repeating: "*", count: size), count: size)
        playersPositions = Array(repeating: [0, 0], count: playersCount)
        snakePositions = addSnakes(gameField: &board, size: size, snakesCount: snakesCount)
        stairPositions = addStairs(gameField: &board, size: size, stairsCount: stairsCount)
        currentPlayer = 0
        lastRoll = nil
        winner = nil
    }

    //функция хода игрока
    private func rollDice() {
        guard winner == nil else { return }

        let roll = Int.random(in: 1...6)
        lastRoll = roll

        let index = currentPlayer
        var pos = playersPositions[index]

        var x = pos[0] + (pos[1] + roll) / size
        var y = (pos[1] + roll) % size

        //если вылетели за поле - ставим в правый нижний угол
        if x >= size {
            x = size - 1
            y = size - 1
        }

        pos = [x, y]

        //анимация движения по кубику
        withAnimation(.easeInOut(duration: 0.35)) {
            playersPositions[index] = pos
        }

        //через небольшую паузу проверяем змею/лестницу и окончание хода
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            self.finishMove(for: index)
        }
    }
    
    //функция отвечает за то, что будет с игроком, когда он попал на конкретную клетку
    private func finishMove(for index: Int) {
        //проверяем, есть ли змея или лестница под игроком
        let key = "\(playersPositions[index][0]),\(playersPositions[index][1])"

        //флажок показывает, перемещался ли игрок по лестнице или змее
        var didJump = false

        //делаем анимации
        if let tail = snakePositions[key] {
            //анимация по змее
            didJump = true
            withAnimation(.easeInOut(duration: 0.35)) {
                playersPositions[index] = tail
            }
        }
        else if let top = stairPositions[key] {
            //анимация по лестнице
            didJump = true
            withAnimation(.easeInOut(duration: 0.35)) {
                playersPositions[index] = top
            }
        }

        //небольшая пауза после прыжка, чтобы анимация успела проиграться
        let delayAfterJump = didJump ? 0.4 : 0.0

        //ждём завершения второй анимации (если была), потом проверяем победу / передаём ход
        DispatchQueue.main.asyncAfter(deadline: .now() + delayAfterJump) {
            let px = self.playersPositions[index][0]
            let py = self.playersPositions[index][1]

            if px == self.size - 1 && py == self.size - 1 {
                //победа
                self.winner = index
                
                //сохраняем игру
                saveGameResult(
                        playersCount: playersCount,
                        winnerIndex: index,
                        snakesCount: snakesCount,
                        stairsCount: stairsCount
                    )
            }
            else {
                //передать ход следующему игроку
                self.currentPlayer = (index + 1) % self.playersCount
            }
        }
    }

    //функция добавляет змей на игровое поле
    private func addSnakes(gameField: inout [[String]],
                           size: Int,
                           snakesCount: Int) -> [String: [Int]] {
        var snakePositions: [String: [Int]] = [:]

        let startX = 0
        let startY = 0
        let finishX = size - 1
        let finishY = size - 1

        for _ in 0..<snakesCount {
            var headCoordinates: [Int] = []
            var tailCoordinates: [Int] = []

            //голова змеи
            while true {
                let random1X = Int.random(in: 1..<size)
                let random1Y = Int.random(in: 0..<size)

                if gameField[random1X][random1Y] == "*" &&
                   !(random1X == startX && random1Y == startY) &&
                   !(random1X == finishX && random1Y == finishY) {

                    gameField[random1X][random1Y] = "↑"
                    headCoordinates = [random1X, random1Y]
                    break
                }
            }

            //хвост змеи
            while true {
                let random2X = Int.random(in: 0..<size)
                let random2Y = Int.random(in: 0..<size)

                if random2X < headCoordinates[0] &&
                   gameField[random2X][random2Y] == "*" &&
                   !(random2X == startX && random2Y == startY) &&
                   !(random2X == finishX && random2Y == finishY) {

                    gameField[random2X][random2Y] = "0"
                    tailCoordinates = [random2X, random2Y]
                    break
                }
            }

            //записываем координаты в словарь
            let headKey = "\(headCoordinates[0]),\(headCoordinates[1])"
            snakePositions[headKey] = tailCoordinates
        }

        return snakePositions
    }

    //функция добавляет лестницы на игровое поле
    private func addStairs(gameField: inout [[String]],
                           size: Int,
                           stairsCount: Int) -> [String: [Int]] {
        var stairsPositions: [String: [Int]] = [:]

        let startX = 0
        let startY = 0
        let finishX = size - 1
        let finishY = size - 1

        for _ in 0..<stairsCount {
            var beginingCoordinates: [Int] = []
            var endingCoordinates: [Int] = []

            //начало лестницы
            while true {
                let random1X = Int.random(in: 0..<size-1)
                let random1Y = Int.random(in: 0..<size)

                if gameField[random1X][random1Y] == "*" &&
                   !(random1X == startX && random1Y == startY) &&
                   !(random1X == finishX && random1Y == finishY) {

                    gameField[random1X][random1Y] = "↓"
                    beginingCoordinates = [random1X, random1Y]
                    break
                }
            }

            //конец лестницы
            while true {
                let random2X = Int.random(in: 0..<size)
                let random2Y = Int.random(in: 0..<size)

                if random2X > beginingCoordinates[0] &&
                   gameField[random2X][random2Y] == "*" &&
                   !(random2X == startX && random2Y == startY) &&
                   !(random2X == finishX && random2Y == finishY) {

                    gameField[random2X][random2Y] = "#"
                    endingCoordinates = [random2X, random2Y]
                    break
                }
            }
            
            //записываем координаты в словарь
            let headKey = "\(beginingCoordinates[0]),\(beginingCoordinates[1])"
            stairsPositions[headKey] = endingCoordinates
        }

        return stairsPositions
    }
    
    //функция отвечает только за отрисовку фишек игроков, чтобы они красиво стояли в клетке и не перекрывали друг друга
    private func playerTokensLayer(cellSize: CGFloat) -> some View {
        //группируем индексы игроков по их позиции (row, col)
        let groups = Dictionary(grouping: playersPositions.indices, by: { idx -> CellKey in
            let pos = playersPositions[idx]
            return CellKey(row: pos[0], col: pos[1])
        })

        //общий слой с фишками
        return ZStack {
            //рисуем для занятой игроками клеток контейнеры
            ForEach(Array(groups.keys), id: \.self) { key in
                let row = key.row
                let col = key.col
                let playersHere = groups[key] ?? [] //игроки в этой клетке

                //разбиваем игроков по строкам по 2 в каждой
                let rowsOfPlayers: [[Int]] = stride(from: 0, to: playersHere.count, by: 2).map { start in
                    Array(playersHere[start..<min(start + 2, playersHere.count)])
                }

                //внутренняя разметка для кружков
                VStack(spacing: cellSize * 0.06) {        //расстояние между рядами
                    ForEach(0..<rowsOfPlayers.count, id: \.self) { rowIndex in
                        let rowPlayers = rowsOfPlayers[rowIndex]

                        HStack(spacing: cellSize * 0.06) { //расстояние между кружками
                            ForEach(rowPlayers, id: \.self) { idx in
                                Circle()
                                    .fill(playerColor(idx))
                                    .frame(width: cellSize * 0.28, height: cellSize * 0.28)
                                    .overlay(
                                        Text("\(idx + 1)")
                                            .font(.system(size: cellSize * 0.18, weight: .bold))
                                            .foregroundColor(.white)
                                    )
                            }
                        }
                    }
                }
                //центрируем всю "решётку" в клетке
                .position(
                    x: CGFloat(col) * cellSize + cellSize / 2,
                    y: CGFloat(row) * cellSize + cellSize / 2
                )
            }
        }
        .animation(.easeInOut(duration: 0.35), value: playersPositions)
    }
    
    //функция для сохранения результатов игры
    func saveGameResult(playersCount: Int,
                        winnerIndex: Int,
                        snakesCount: Int,
                        stairsCount: Int) {
        let result = GameResult(
            id: UUID(),
            date: Date(),
            playersCount: playersCount,
            winnerIndex: winnerIndex,
            snakesCount: snakesCount,
            stairsCount: stairsCount
        )

        let defaults = UserDefaults.standard

        //все сохраненные игры
        var results: [GameResult] = []

        //если в UserDefaults уже есть данные достаем их
        if let data = defaults.data(forKey: savedGamesKey),
           let decoded = try? JSONDecoder().decode([GameResult].self, from: data) {
            results = decoded
        }

        //и добавляем новые
        results.append(result)

        //кодируем и засовываем в UserDefaults
        if let encoded = try? JSONEncoder().encode(results) {
            defaults.set(encoded, forKey: savedGamesKey)
        }
    }
}

//структура для того, чтобы удобно использовать клетку поля как ключ в словаре
struct CellKey: Hashable {
    let row: Int
    let col: Int
}

//структура для сохранения игры в UserDefaults
struct GameResult: Codable, Identifiable {
    let id: UUID
    let date: Date           // время окончания игры
    let playersCount: Int    // количество игроков
    let winnerIndex: Int     // индекс победителя (0-based)
    let snakesCount: Int     // количество змей
    let stairsCount: Int     // количество лестниц
}


//структура для разных языков
struct GameFieldTexts {
    var winner: String          // "Победил игрок"
    var restart: String         // "Начать игру заново"
    var playerTurn: String      // "Ход игрока"
    var rolledNumber: String    // "Выпало число"
    var move: String            // "Походить"
    var title: String           // "Игровое поле"
}

