//
//  ContentView.swift
//  BreweryFinder
//
//  Created by Chester Davidson on 4/5/26.
//

import SwiftUI

struct ContentView: View {
    
    let usStates: [String] = [
        "Alabama", "Alaska", "Arizona", "Arkansas", "California", "Colorado", "Connecticut", "Delaware", "Florida", "Georgia", "Hawaii", "Idaho", "Illinois", "Indiana", "Iowa", "Kansas", "Kentucky", "Louisiana", "Maine", "Maryland", "Massachusetts", "Michigan", "Minnesota", "Mississippi", "Missouri", "Montana", "Nebraska", "Nevada", "New Hampshire", "New Jersey", "New Mexico", "New York", "North Carolina", "North Dakota", "Ohio", "Oklahoma", "Oregon", "Pennsylvania", "Rhode Island", "South Carolina","South Dakota", "Tennessee", "Texas", "Utah", "Vermont", "Virginia", "Washington", "West Virginia", "Wisconsin", "Wyoming"
    ]
    
    @State var selectedState = "California"
    var body: some View {
            NavigationStack {
                VStack(spacing: 32) {
                    Spacer()
                    
                    VStack(spacing: 8) {
                        Text("Select your state")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Picker("Select a State", selection: $selectedState) {
                            ForEach(usStates, id: \.self) { state in
                                Text(state).tag(state)
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(height: 150)
                    }
                    
                    NavigationLink(destination: BreweryGridView(stateCode: selectedState)) {
                        Text("Search Breweries")
                            .font(.headline)
                            .frame(maxWidth: .infinity, minHeight: 55)
                            .background(Color.blue)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12)) // Makes the button match your grid cards
                            .padding(.horizontal)
                    }
                    
                    Spacer()
                }
              
                .navigationTitle("Grab a Beer")
                .navigationBarTitleDisplayMode(.inline)

            }
        }
    }

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
