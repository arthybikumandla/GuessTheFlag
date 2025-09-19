//
//  ContentView.swift
//  CountryFlags
//
//  Created by Arthy Bikumandla on 04/09/25.
//

import SwiftUI

struct FlagImage: ViewModifier{
    func body(content: Content) -> some View {
        content
            .shadow(radius: 8)
            .clipShape(.capsule)
    }
}
struct Headings: ViewModifier{
    func body(content: Content) -> some View {
        content
            .font(.largeTitle.bold())
    }
}

extension View{
    func headings() -> some View{
        modifier(Headings())
    }
}

struct ContentView: View {
    @State private var countries = ["estonia", "france", "germany", "ireland", "italy","monaco", "nigeria", "poland","russia", "spain", "uk", "us"].shuffled()
    @State private var correctAns = Int.random(in: 0...2)
    @State private var scoreFlag = false
    @State private var result = ""
    @State private var score = 0
    @State private var totalTimesPlayed = 0
    @State private var restart = false
    
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [.cyan, .brown, .black], startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            VStack(spacing:20){
                Text("Guess the country flag").headings()
                VStack(spacing: 20){
                    VStack{
                        Text("Select the right option for the country").bold()
                        Text("\" \(countries[correctAns]) \"").headings()
                    }
                    ForEach(0..<3){ i in
                        Button(){
                            ansTapped(num: i)
                        }label: {
                            Text("\(i+1).").foregroundColor(.black)
                            Image(countries[i])
                                .modifier(FlagImage())
                        }
                    }
                }
                Text("Score : \(score)/\(totalTimesPlayed)")
                    .foregroundColor(.white)
            }
            .alert(result, isPresented: $scoreFlag){
                Button("Continue" , action: continueNext)
            }message: {
                Text("Your score is \(score)/\(totalTimesPlayed)")
            }
            .alert("Final score : \(score)",isPresented: $restart){
                Button("Restart", action: restartGame)
            }
        }
    }
    func ansTapped(num : Int){
        totalTimesPlayed += 1
        if (num == correctAns){
            result = "Correct Answer"
            score += 1
        }
        else{
            result = "Wrong Answer, you have choosen the flag of \(countries[num])"
        }
        scoreFlag = true
    }
    func continueNext(){
        if(totalTimesPlayed < 8){
            countries.shuffle()
            correctAns = Int.random(in: 0...2)
        }
        else{
            restart = true
        }
    }
    func restartGame(){
        score = 0
        totalTimesPlayed = 0
        restart = false
    }
}

#Preview {
    ContentView()
}
