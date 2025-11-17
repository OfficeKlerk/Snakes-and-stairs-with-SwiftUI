//
//  MainMenuView.swift
//  SnakesAndStarisGraphic
//
//  Created by Леон Слободян on 17.11.2025.
//

import SwiftUI

//главное меню
struct MainMenuView : View {
    @State private var language: String = "Русский"   //язык
    @State private var playersCount: Int = 2          //кол-во игроков
    
    private let languages =
    ["Русский", "English", "Deutsch", "Español",
    "Français", "Italiano", "Português", "中文",
     "日本語", "한국어"]                                  //список доступных языков
    
    private let menuTexts: [String: MenuTexts] = [     //словарь: ключ - язык, значение - структура MenuTexts
        "Русский": MenuTexts(
            language: "Язык",
            rules: "Правила",
            lastGames: "Предыдущие игры",
            play: "Играть",
            playersCount: "Количество игроков"
        ),

        "English": MenuTexts(
            language: "Language",
            rules: "Rules",
            lastGames: "Last games",
            play: "Play",
            playersCount: "Number of players"
        ),

        "Deutsch": MenuTexts(
            language: "Sprache",
            rules: "Regeln",
            lastGames: "Frühere Spiele",
            play: "Spielen",
            playersCount: "Spieleranzahl"
        ),

        "Español": MenuTexts(
            language: "Idioma",
            rules: "Reglas",
            lastGames: "Partidas anteriores",
            play: "Jugar",
            playersCount: "Número de jugadores"
        ),

        "Français": MenuTexts(
            language: "Langue",
            rules: "Règles",
            lastGames: "Parties précédentes",
            play: "Jouer",
            playersCount: "Nombre de joueurs"
        ),

        "Italiano": MenuTexts(
            language: "Lingua",
            rules: "Regole",
            lastGames: "Partite precedenti",
            play: "Giocare",
            playersCount: "Numero di giocatori"
        ),

        "Português": MenuTexts(
            language: "Idioma",
            rules: "Regras",
            lastGames: "Jogos anteriores",
            play: "Jogar",
            playersCount: "Número de jogadores"
        ),

        "中文": MenuTexts(
            language: "语言",
            rules: "规则",
            lastGames: "历史游戏",
            play: "开始游戏",
            playersCount: "玩家人数"
        ),

        "日本語": MenuTexts(
            language: "言語",
            rules: "ルール",
            lastGames: "前のゲーム",
            play: "プレイ",
            playersCount: "プレイヤー人数"
        ),

        "한국어": MenuTexts(
            language: "언어",
            rules: "규칙",
            lastGames: "지난 게임",
            play: "플레이",
            playersCount: "플레이어 수"
        )
    ]
    
    
    var body: some View{
        NavigationStack{
            ZStack{
                //задний фон
                LinearGradient(gradient: Gradient(colors: [.orange, .white]), startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea(edges: .all)
                
                //основной стек
                VStack(alignment: .center, spacing: 32){
                    
                    //выбор языка
                    HStack{
                        Text(menuTexts[language]!.language + ":")
                            .font(.system(size: 32, weight: .semibold, design: .default))
                        Spacer()
                        languageMenu
                    }
                    .padding(40)
                    .padding(.top, 150)
                    
                    //правила
                    NavigationLink {
                        RulesView(language: language)
                    } label: {
                        menuButtonLabel(title: menuTexts[language]!.rules)
                    }
                    .buttonStyle(.plain)
                    
                    //предыдущие игры
                    NavigationLink {
                        SavedGamesView(language: language)
                    } label: {
                        menuButtonLabel(title: menuTexts[language]!.lastGames)
                    }
                    .buttonStyle(.plain)
                    
                    //играть
                    NavigationLink {
                        GameFieldView(
                            playersCount: playersCount,
                            snakesCount: Int.random(in: 2...4),
                            stairsCount: Int.random(in: 2...4),
                            language: language
                        )
                    } label: {
                        menuButtonLabel(title: menuTexts[language]!.play)
                    }
                    .buttonStyle(.plain)
                    
                    //выбор кол-ва игроков
                    HStack{
                        Text(menuTexts[language]!.playersCount + ":")
                            .font(.system(size: 25, weight: .semibold, design: .default))
                        Spacer()
                        playerCountMenu
                    }
                    .padding(40)
                    
                    Spacer()
                    
                }
                
            }
        }
    }
    
    //ф-я возвращает вьюшку лейбла (для кнопки "играть", "предыдущие игры", "правила)
    func menuButtonLabel(title: String) -> some View {
        Text(title)
            .font(.system(size: 24, weight: .semibold))
            .frame(width: 250)
            .padding(.vertical, 8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.black, lineWidth: 2)
            )
            .background(
                Color.white
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            )
    }
}

extension MainMenuView{
    //выпадающий список с доступными языками
    var languageMenu: some View{
        //используем Menu от Apple
        Menu {
            ForEach(languages, id: \.self){ lang in
                Button(lang){
                    language = lang
                }
            }
        }
        label: {
            Text(language)
                .frame(maxWidth: .infinity)
                .padding(6)
                .font(.system(size: 25, weight: .semibold, design: .default))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 2)

                )
                
        }
        .frame(width: 140)
        .buttonStyle(.plain)
        .background(
            Color.white
                .clipShape(RoundedRectangle(cornerRadius: 10))
        )
    }
    
    //выпадающий список с доступными кол-вами игроков
    var playerCountMenu: some View {
        Menu {
            ForEach(2...6, id: \.self) { count in
                Button("\(count)") {
                    playersCount = count
                }
            }
        } label: {
            Text("\(playersCount)")
                .frame(maxWidth: .infinity)
                .padding(6)
                .font(.system(size: 25, weight: .semibold, design: .default))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 2)
                )
                .background(
                    Color.white
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                )
        }
        .frame(width: 50)
        .buttonStyle(.plain)
    }
}

//структура для хранения значений каждой надписи на странице
struct MenuTexts {
    var language: String
    var rules: String
    var lastGames: String
    var play: String
    var playersCount: String
}

