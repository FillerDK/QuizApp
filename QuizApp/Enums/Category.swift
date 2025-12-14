//
//  Category.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

enum Category: Int, CaseIterable, Identifiable {
    case generalKnowledge = 9
    case books = 10
    case film = 11
    case music = 12
    case musicalAndTheatres = 13
    case television = 14
    case videoGames = 15
    case boardGames = 16
    case scienceAndNature = 17
    case computers = 18
    case mathematic = 19
    case mythology = 20
    case sports = 21
    case geography = 22
    case history = 23
    case politics = 24
    case art = 25
    case celebreties = 26
    case animals = 27
    case vehicles = 28
    case comics = 29
    case gadgets = 30
    case japaneseAnimeAndManga = 31
    case cartoonAndAnimations = 32
    
    var id: Int { rawValue }
}
