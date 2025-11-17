//
//  RulesView.swift
//  SnakesAndStarisGraphic
//
//  Created by Леон Слободян on 17.11.2025.
//

import SwiftUI

//вьюшка для правил
struct RulesView: View {
    let language: String
    private let rulesTexts: [String: RulesTexts] = [

        "Русский": RulesTexts(
            title: "Правила игры «Лестницы и змеи»",
            goalTitle: "Цель игры",
            goalText: """
                    Игроки по очереди бросают кубик и передвигают свою фишку по клеткам игрового поля.
                    Цель — первым добраться до последней клетки поля.
                    """,
            gameplayTitle: "Ход игры",
            gameplayText: """
                        1. Все фишки начинают в верхнем левом углу.
                        2. Игрок бросает кубик и двигает фишку на столько клеток, сколько выпало на кубике.
                        3. Если фишка попадает на нижний конец лестницы — она поднимается вверх.
                        4. Если фишка попадает на голову змеи — она спускается вниз.
                        """,
            victoryTitle: "Победа",
            victoryText: """
                        Побеждает игрок, который первым попадает на последнюю клетку игрового поля.
                        """
        ),

        "English": RulesTexts(
            title: "Rules of the game «Snakes and Ladders»",
            goalTitle: "Goal of the game",
            goalText: """
                    Players take turns rolling the dice and moving their tokens across the board.
                    The goal is to be the first to reach the final square.
                    """,
            gameplayTitle: "Gameplay",
            gameplayText: """
                        1. All tokens start at the beginning of the board.
                        2. A player rolls the dice and moves forward the shown number.
                        3. Landing on a ladder moves the token up.
                        4. Landing on a snake moves the token down.
                        """,
            victoryTitle: "Victory",
            victoryText: """
                        The first player to reach the final square wins.
                        """
        ),

        "Deutsch": RulesTexts(
            title: "Regeln des Spiels «Schlangen und Leitern»",
            goalTitle: "Ziel des Spiels",
            goalText: """
                    Die Spieler würfeln abwechselnd und bewegen ihre Figuren über das Spielfeld.
                    Ziel ist es, als Erster das letzte Feld zu erreichen.
                    """,
            gameplayTitle: "Spielablauf",
            gameplayText: """
                        1. Alle Figuren starten am Anfang des Spielfelds.
                        2. Der Spieler würfelt und zieht entsprechend der Zahl auf dem Würfel.
                        3. Eine Leiter führt nach oben.
                        4. Eine Schlange führt nach unten.
                        """,
            victoryTitle: "Sieg",
            victoryText: """
                        Gewinnt der Spieler, der zuerst das letzte Feld erreicht.
                        """
        ),

        "Español": RulesTexts(
            title: "Reglas del juego «Serpientes y escaleras»",
            goalTitle: "Objetivo del juego",
            goalText: """
                    Los jugadores lanzan el dado por turnos y mueven su ficha por el tablero.
                    El objetivo es ser el primero en llegar a la última casilla.
                    """,
            gameplayTitle: "Cómo se juega",
            gameplayText: """
                        1. Todas las fichas comienzan al inicio del tablero.
                        2. El jugador lanza el dado y avanza el número indicado.
                        3. Las escaleras hacen subir.
                        4. Las serpientes hacen bajar.
                        """,
            victoryTitle: "Victoria",
            victoryText: """
                        Gana el jugador que llegue primero a la casilla final.
                        """
        ),

        "Français": RulesTexts(
            title: "Règles du jeu «Serpents et Échelles»",
            goalTitle: "But du jeu",
            goalText: """
                    Les joueurs lancent le dé chacun leur tour et avancent leurs pions sur le plateau.
                    Le but est d’être le premier à atteindre la dernière case.
                    """,
            gameplayTitle: "Déroulement",
            gameplayText: """
                        1. Tous les pions commencent au début du plateau.
                        2. Le joueur lance le dé et avance du nombre indiqué.
                        3. Les échelles font monter.
                        4. Les serpents font descendre.
                        """,
            victoryTitle: "Victoire",
            victoryText: """
                        Le premier joueur à atteindre la dernière case gagne.
                        """
        ),

        "Italiano": RulesTexts(
            title: "Regole del gioco «Scale e serpenti»",
            goalTitle: "Obiettivo del gioco",
            goalText: """
                    I giocatori tirano il dado a turno e muovono la pedina sul tabellone.
                    L'obiettivo è arrivare per primi all’ultima casella.
                    """,
            gameplayTitle: "Come si gioca",
            gameplayText: """
                        1. Tutte le pedine iniziano dall’inizio del tabellone.
                        2. Il giocatore tira il dado e avanza della quantità indicata.
                        3. Le scale fanno salire.
                        4. I serpenti fanno scendere.
                        """,
            victoryTitle: "Vittoria",
            victoryText: """
                        Vince chi raggiunge per primo l’ultima casella.
                        """
        ),

        "Português": RulesTexts(
            title: "Regras do jogo «Cobras e escadas»",
            goalTitle: "Objetivo do jogo",
            goalText: """
                    Os jogadores rolam o dado e movem suas peças pelo tabuleiro.
                    O objetivo é chegar primeiro à última casa.
                    """,
            gameplayTitle: "Como jogar",
            gameplayText: """
                        1. Todas as peças começam no início do tabuleiro.
                        2. O jogador joga o dado e avança o número tirado.
                        3. Escadas fazem subir.
                        4. Cobras fazem descer.
                        """,
            victoryTitle: "Vitória",
            victoryText: """
                        Ganha quem alcançar primeiro a última casa.
                        """
        ),

        "中文": RulesTexts(
            title: "《蛇与梯子》游戏规则",
            goalTitle: "游戏目标",
            goalText: """
                    玩家轮流掷骰子并在棋盘上移动棋子。
                    目标是最先到达最后一格。
                    """,
            gameplayTitle: "游戏流程",
            gameplayText: """
                    1. 棋子从起始位置开始。
                    2. 掷骰子并前进相应的格数。
                    3. 遇到梯子则向上爬。
                    4. 遇到蛇则向下滑。
                    """,
            victoryTitle: "胜利条件",
            victoryText: """
                    最先到达最后一格的玩家获胜。
                    """
        ),

        "日本語": RulesTexts(
            title: "「ヘビとはしご」ゲームのルール",
            goalTitle: "ゲームの目的",
            goalText: """
                    プレイヤーは順番にサイコロを振り、コマを進めます。
                    目的は最後のマスに最初に到達することです。
                    """,
            gameplayTitle: "遊び方",
            gameplayText: """
                        1. すべてのコマは開始地点からスタートします。
                        2. サイコロを振り、出た数だけ進みます。
                        3. はしごに止まったら上へ登ります。
                        4. ヘビに止まったら下へ降ります。
                        """,
            victoryTitle: "勝利",
            victoryText: """
                        最後のマスに最初に到達したプレイヤーが勝ちです。
                        """
        ),

        "한국어": RulesTexts(
            title: "뱀과 사다리 게임 규칙",
            goalTitle: "게임 목표",
            goalText: """
                    플레이어는 번갈아 주사위를 굴려 말을 이동시킵니다.
                    목표는 가장 먼저 마지막 칸에 도착하는 것입니다.
                    """,
            gameplayTitle: "게임 진행",
            gameplayText: """
                        1. 모든 말은 시작 칸에서 출발합니다.
                        2. 주사위를 굴린 숫자만큼 이동합니다.
                        3. 사다리를 만나면 위로 올라갑니다.
                        4. 뱀을 만나면 아래로 내려갑니다.
                        """,
            victoryTitle: "승리",
            victoryText: """
                        마지막 칸에 먼저 도달한 플레이어가 승리합니다.
                        """
        )
    ]
    
    var body: some View {
        ZStack{
            //задний фон
            LinearGradient(gradient: Gradient(colors: [.orange, .white]), startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea(edges: .all)
            
            //основной контент
            VStack(alignment: .leading, spacing: 16) {
                //"правила"
                Text(rulesTexts[language]!.title)
                    .font(.title2)
                    .bold()
                
                Group {
                    Text(rulesTexts[language]!.goalTitle)
                        .font(.headline)
                    Text(rulesTexts[language]!.goalText)
                    
                    Text(rulesTexts[language]!.gameplayTitle)
                        .font(.headline)
                    Text(rulesTexts[language]!.gameplayText)
                    
                    Text(rulesTexts[language]!.victoryTitle)
                        .font(.headline)
                    Text(rulesTexts[language]!.victoryText)
                }
                Spacer()
                
            }
            .padding()
        }
        .navigationTitle(rulesTexts[language]!.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}



struct RulesTexts {
    let title: String
    
    let goalTitle: String
    let goalText: String
    let gameplayTitle: String
    let gameplayText: String
    
    let victoryTitle: String
    let victoryText: String
}

#Preview {
    RulesView(language: "Русский")
}
