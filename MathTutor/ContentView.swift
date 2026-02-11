//
//  ContentView.swift
//  MathTutor
//
//  Created by GARCIA, YAHIR on 2/9/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Group {
                    Text(firstNumberEmojis)
                    Text("+")
                    Text(secondNumberEmojis)
                }
            
            
            
            .font(Font.system(size: 80))
            .multilineTextAlignment(.center)
            .minimumScaleFactor(0.5)
            
            Spacer()
            
            
            Text("\(firstNumber) + \(secondNumber) = ")
                .font(.largeTitle)
            
            TextField("", text: $answer)
                .font(.largeTitle)
                .frame(width: 60)
                .textFieldStyle(.roundedBorder)
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(.gray, lineWidth: 2)
                }
                .multilineTextAlignment(.center)
                .keyboardType(.numberPad)
                .focused($isFocused)
            
            Button("Guess") {
                isFocused = false
                guard let answerValue = Int(answer) else { //invalid
                    return
                }
                if answerValue == firstNumber + secondNumber {
                    playSound(soundName: "correct")
                } else {
                    playSound(soundName: "wrong")
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(answer.isEmpty)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
