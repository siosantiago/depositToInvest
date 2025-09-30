//
//  QuestionaireListView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/28/25.
//

import SwiftUI

struct QuestionaireListView: View {
    @Environment(\.dismiss) var dismiss
    
    let questions = RiskQuestionaireQuestion.questions
    @StateObject
    var viewModel = QuestionaireListViewModel()
    
    var body: some View {
        NavigationStack {
            
                List {
                    Section {
                        ForEach($viewModel.questions) { $question in
                            Text(question.question)
                            ForEach(question.multipleChoiceAnswers) { answer in
                                HStack {
                                    Image(systemName: answer.isClicked
                                          ? "checkmark.circle.fill"
                                          : "circle")
                                    .imageScale(.large)
                                    .tint(.black)
                                    .onTapGesture{
                                        viewModel.answerClicked(question: question.question, answer: answer.text)
                                    }
                                    Text(answer.text)
                                }
                            }
                        }.listRowSeparator(.hidden)
                    }
                    Section {
                        HStack {
                            Spacer()
                            Button("Result") {
                                viewModel.calculateScore()
                                dismiss()
                            }
                            .buttonStyle(.glass)
                            Spacer()
                            
                        }.listRowSeparator(.hidden)
                        .listRowBackground(Color.white)
                    }
                    
                    
                }.listStyle(.plain).toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel", systemImage: "xmark") {
                            dismiss()
                        }
                    }
                }
            
        }
        
    }
}

#Preview {
    QuestionaireListView()
}
