//
//  QuestionaireListViewModel.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/29/25.
//


import Foundation
internal import Combine

class QuestionaireListViewModel: ObservableObject {
    @Published
    var questions = RiskQuestionaireQuestion.questions
    var riskQuestionaire = RiskQuestionaireQuestion(question: "", multipleChoiceAnswers: [])
    init() {
        
    }
    func answerClicked(question: String, answer: String) {
        for x in 0..<questions.count {
            if questions[x].question == question {
                for y in 0..<questions[x].multipleChoiceAnswers.count {
                    if questions[x].multipleChoiceAnswers[y].text == answer {
                        questions[x].multipleChoiceAnswers[y].isClicked.toggle()
                    } else {
                        questions[x].multipleChoiceAnswers[y].isClicked = false
                    }
                }
            }
        }
    }
    
    func calculateScore() {
        var result = 0
        for x in 0..<questions.count {
            for y in 0..<questions[x].multipleChoiceAnswers.count {
                if questions[x].multipleChoiceAnswers[y].isClicked {
                    result += questions[x].multipleChoiceAnswers[y].score
                }
            }
        }
        print(result)
        print(Double(result) / Double(riskQuestionaire.getHighestRisk()))
    }
}

