//
//  ContentView.swift
//  DiceRoller
//
//  Created by USER922-41 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var numberDot = 1
    @State private var numberDo = 1
    @State private var numberD = 1
    
    var body: some View {
        Text("ทอยเต่า")
            .font(.largeTitle)
            .bold()
        HStack{
            
            VStack{
                Image(systemName: "die.face.\(numberDot)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDot = Int.random(in: 1...6)
                    }
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
            VStack{
                Image(systemName: "die.face.\(numberDo)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDo = Int.random(in: 1...6)
                    }
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
            VStack{
                Image(systemName: "die.face.\(numberD)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberD = Int.random(in: 1...6)
                    }
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
        }
        
        Text("\(numberDot+numberDo+numberD)")
            .font(.system(size: 70))
        
        Button(action:{
            numberDot = 1
            numberDo = 1
            numberD = 1
        },label:{
            Text("Reset")
                .underline()
        })
    }
}

#Preview {
    ContentView()
}
