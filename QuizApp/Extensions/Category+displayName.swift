//
//  Category+displayName.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

extension Category {
    var displayName: String {
        switch self {
        case .generalKnowledge: "General Knowledge"
        case .books: "Entertainment: Books"
        case .film: "Entertainment: Film"
        case .music: "Entertainment: Music"
        case .musicalAndTheatres: "Entertainment: Musicals & Theatres"
        case .television: "Entertainment: Television"
        case .videoGames: "Entertainment: Video Games"
        case .boardGames: "Entertainment: Board Games"
        case .scienceAndNature: "Science & Nature"
        case .computers: "Science: Computers"
        case .mathematic: "Science: Mathematics"
        case .mythology: "Mythology"
        case .sports: "Sports"
        case .geography: "Geography"
        case .history: "History"
        case .politics: "Politics"
        case .art: "Art"
        case .celebreties: "Celebrities"
        case .animals: "Animals"
        case .vehicles: "Vehicles"
        case .comics: "Entertainment: Comics"
        case .gadgets: "Science: Gadgets"
        case .japaneseAnimeAndManga: "Entertainment: Japanese Anime & Manga"
        case .cartoonAndAnimations: "Entertainment: Cartoon & Animations"
        }
    }
}
