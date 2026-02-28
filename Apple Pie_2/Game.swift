//
//  Game.swift
//  Apple Pie_2
//
//  Created by Ульяна Хамылёва on 12.02.2026.
//

import Foundation

struct Game {
    var word: String
    var IncorrectMoverRemaining: Int
    var guessedLetters: [Character]
    var formattedWord: String {
        var guessedWord = ""
        
        for letter in word {
            if guessedLetters.contains(letter) {
                guessedWord += "\(letter)"
            } else {
                guessedWord += "_"
            }
        }
        
        return guessedWord
    }
    
    mutating func playerGuessed(_ character: Character) {
        guessedLetters.append(character)
        
        if !word.contains(character) {
            IncorrectMoverRemaining -= 1
        }
    }
    
}
