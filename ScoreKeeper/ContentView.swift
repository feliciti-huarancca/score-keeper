//
//  ContentView.swift
//  ScoreKeeper
//
//  Created by CWIOnRamp on 3/7/25.
//

import SwiftUI

struct ContentView: View {
    @State private var players: [Player] = [
        Player(name: "Elisa", score: 0),
        Player(name: "Feliciti", score: 0),
        Player(name: "Liam", score: 0)
    ]
    
    var body: some View {
        
        VStack(alignment: .leading) {
            Text("Score Keeper")
                .font(.title)
                .bold()
                .padding(.bottom)
            
            Grid {
                GridRow {
                    Text("Player")
                        .gridColumnAlignment(.leading)
                    Text("Score")
                }
                .font(.headline)
                //$player.name, player.score is biding something
                ForEach($players) {
                    $player in
                    GridRow {
                        TextField("Name", text: $player.name)
                        Text("\(player.score)")
                        Stepper("\(player.score)", value: $player.score)
                            .labelsHidden()
                        //Stepper("\(players[index])", value: $players[index].score)
                    }
                }
            }
            .padding(.vertical)
            
            Button("Add Player", systemImage: "plus") {
                players.append(Player(name: "", score: 0))
            }
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
