//
//  RiskQuestionaire.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/28/25.
//

import Foundation

struct RiskQuestionaireQuestion: Identifiable{
    let id = UUID()
    var question: String
    var multipleChoiceAnswers: [Answer]
    let highestRisk = 46
    
    func getHighestRisk() -> Int {
        return highestRisk
    }
    
}

struct Answer: Identifiable {
    let id = UUID()
    let text: String
    let score: Int
    var isClicked = false
    init(_ text: String,_ score: Int) {
        self.text = text
        self.score = score
    }
}

extension RiskQuestionaireQuestion {
    
    static let questions: [RiskQuestionaireQuestion] = [
        RiskQuestionaireQuestion(
            question: "In general, how would your best friend describe you as a risk taker?",
            multipleChoiceAnswers: [
                Answer("A real gambler", 4),
                Answer("Willing to take risks after completing adequate research", 3),
                Answer("Cautious", 2),
                Answer("A real risk avoider", 1),
            ]),
        RiskQuestionaireQuestion(
                question: "You are on a TV game show and can choose one of the following; which would you take?",
                multipleChoiceAnswers: [
                    Answer("$1,000 in cash", 1),
                    Answer("A 50% chance at winning $5,000", 2),
                    Answer("A 25% chance at winning $10,000", 3),
                    Answer("A 5% chance at winning $100,000", 4)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "You have just finished saving for a 'once-in-a-lifetime' vacation. Three weeks before you plan to leave, you lose your job. You would:",
                multipleChoiceAnswers: [
                    Answer("Cancel the vacation", 1),
                    Answer("Take a much more modest vacation", 2),
                    Answer("Go as scheduled, reasoning that you need the time to prepare for a job search", 3),
                    Answer("Extend your vacation, because this might be your last chance to go first-class", 4)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "If you unexpectedly received $20,000 to invest, what would you do?",
                multipleChoiceAnswers: [
                    Answer("Deposit it in a bank account, money market account, or insured CD", 1),
                    Answer("Invest it in safe high-quality bonds or bond mutual funds", 2),
                    Answer("Invest it in stocks or stock mutual funds", 3)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "In terms of experience, how comfortable are you investing in stocks or stock mutual funds?",
                multipleChoiceAnswers: [
                    Answer("Not at all comfortable", 1),
                    Answer("Somewhat comfortable", 2),
                    Answer("Very comfortable", 3)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "When you think of the word 'risk,' which of the following words comes to mind first?",
                multipleChoiceAnswers: [
                    Answer("Loss", 1),
                    Answer("Uncertainty", 2),
                    Answer("Opportunity", 3),
                    Answer("Thrill", 4)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "Some experts are predicting prices of hard assets (gold, jewels, collectibles, and real estate) to increase in value; bond prices may fall, however, government bonds are relatively safe. Most of your assets are in high-interest government bonds. What would you do?",
                multipleChoiceAnswers: [
                    Answer("Hold the bonds", 1),
                    Answer("Sell the bonds, put half into money market accounts and half into hard assets", 2),
                    Answer("Sell the bonds and put the total proceeds into hard assets", 3),
                    Answer("Sell the bonds, put all the money into hard assets, and borrow additional money to buy more", 4)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "Given the best and worst case returns of the following four investment choices, which would you prefer?",
                multipleChoiceAnswers: [
                    Answer("$200 gain best case; $0 gain/loss worst case", 1),
                    Answer("$800 gain best case; $200 loss worst case", 2),
                    Answer("$2,600 gain best case; $800 loss worst case", 3),
                    Answer("$4,800 gain best case; $2,400 loss worst case", 4)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "In addition to whatever you own, you have been given $1,000. You are now asked to choose between:",
                multipleChoiceAnswers: [
                    Answer("A sure gain of $500", 1),
                    Answer("A 50% chance to gain $1,000 and a 50% chance to gain nothing", 3)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "In addition to whatever you own, you have been given $2,000. You are now asked to choose between:",
                multipleChoiceAnswers: [
                    Answer("A sure loss of $500", 1),
                    Answer("A 50% chance to lose $1,000 and a 50% chance to lose nothing", 3)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "Suppose a relative left you an inheritance of $100,000, stipulating that you invest ALL the money in ONE of the following choices. Which one would you select?",
                multipleChoiceAnswers: [
                    Answer("A savings account or money market mutual fund", 1),
                    Answer("A mutual fund that owns stocks and bonds", 2),
                    Answer("A portfolio of 15 common stocks", 3),
                    Answer("Commodities like gold, silver, and oil", 4)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "If you had to invest $20,000, which of the following investment choices would you find most appealing?",
                multipleChoiceAnswers: [
                    Answer("60% in low-risk, 30% in medium-risk, 10% in high-risk investments", 1),
                    Answer("30% in low-risk, 40% in medium-risk, 30% in high-risk investments", 2),
                    Answer("10% in low-risk, 40% in medium-risk, 50% in high-risk investments", 3)
                ]
            ),
            
            RiskQuestionaireQuestion(
                question: "Your trusted friend and neighbor, an experienced geologist, is putting together a group of investors to fund an exploratory gold mining venture. The venture could pay back 50 to 100 times the investment if successful. If the mine is a bust, the investment is worthless. Estimated chance of success is 20%. If you had the money, how much would you invest?",
                multipleChoiceAnswers: [
                    Answer("Nothing", 1),
                    Answer("One month’s salary", 2),
                    Answer("Three month’s salary", 3),
                    Answer("Six month’s salary", 4)
                ]
            )
    ]
    
    static let ans = """
    If you unexpectedly received $20,000 to invest, what would you do?
    a. b. c. Deposit it in a bank account, money market account, or insured CD
    Invest it in safe high-quality bonds or bond mutual funds
    Invest it in stocks or stock mutual funds
    5. In terms of experience, how comfortable are you investing in stocks or stock mutual funds?
    a. Not at all comfortable
    b. Somewhat comfortable
    c. Very Comfortable
    6. When you think of the word “risk,” which of the following words comes to mind first?
    a. Loss
    b. Uncertainty
    c. Opportunity
    d. Thrill
    """

}
