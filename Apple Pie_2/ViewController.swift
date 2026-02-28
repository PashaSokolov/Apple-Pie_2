//
//  ViewController.swift
//  Apple Pie_2
//
//  Created by Ульяна Хамылёва on 12.02.2026.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet var treeImageView: UIImageView!
    @IBOutlet var correctWordLabel: UILabel!
    @IBOutlet var scoreLabel: UILabel!
    @IBOutlet var letterButtons: [UIButton]!
    
    @IBAction func letterButtonPressed(_ sender: UIButton) {
        sender.isEnabled = false
        let letterString = sender.configuration!.title!
        let letter = Character(letterString.lowercased())
        newGame.playerGuessed(letter)
        updateGameStats()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        newRound()
    }
    let incorrectMovesAllowed = 7
    var totalWins = 0 {
        didSet {
            newRound()
        }
    }
    var totalLosses = 0 {
        didSet {
            newRound()
        }
    }
    
    var listOfWords = ["pie", "apple", "cherry", "orange", "banana", "kiwi", "blueberry", "strawberry", "mango", "peach"]
    var newGame: Game!
    
    func newRound() {
        if !listOfWords.isEmpty {
            let newWord = listOfWords.removeFirst()
            newGame = Game(word: newWord, IncorrectMoverRemaining: incorrectMovesAllowed, guessedLetters: [])
            enableLetterButtons(true)
            updateUI()
        } else {
            enableLetterButtons(false)
        }
        
    }
    
    func enableLetterButtons(_ enable: Bool) {
        for button in letterButtons {
            button.isEnabled = enable
        }
    }
    
    func updateUI() {
        var letters = [String]()
        for letter in newGame.formattedWord {
            letters.append(String(letter))
        }
        let wordsWithSpacing = letters.joined(separator: " ")
        correctWordLabel.text = wordsWithSpacing
        scoreLabel.text = "Wins: \(totalWins), Losses: \(totalLosses)"
        treeImageView.image = UIImage(named: "Tree \(newGame.IncorrectMoverRemaining)")
    }
    
    func updateGameStats() {
        if newGame.IncorrectMoverRemaining == 0 {
            totalLosses += 1
        } else if newGame.word == newGame.formattedWord {
            totalWins += 1
        } else {
            updateUI()
        }
    }
}

