//
//  BreweryGridView.swift
//  BreweryFinder
//
//  Created by Chester Davidson on 4/5/26.
//

import SwiftUI

struct BreweryGridView: View {
    var stateCode : String
    @EnvironmentObject var breweries : BreweryViewModel
    
    let columns = [
        GridItem(.flexible()), GridItem(.flexible())]
    
    
    var body: some View {
        ScrollView {
            if breweries.isLoading {
                ProgressView("Loading Breweries...")
                    .padding()
            } else if breweries.localBreweries.isEmpty {
                Text("No Breweries found in your area.")
                    .padding()
                    .multilineTextAlignment(.center)
            } else {
                LazyVGrid(columns: columns, spacing: 16) {
    
                    ForEach(breweries.localBreweries) { brewery in
                        NavigationLink(destination: BreweryDetailView(brewery: brewery)) {
                            VStack(alignment: .leading, spacing: 10) {
                                Text(brewery.name)
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(.black)
                                    .lineLimit(2)
                                    .multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity, alignment: .center) 
                            .padding(12)
                            .background(.ultraThinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }
                    }
                }
                .padding()
            }
        }
        .task {
            await breweries.fetchBreweries(state: stateCode)
        }
    }
}

struct BreweryGridView_Previews: PreviewProvider {
    static var previews: some View {
        BreweryGridView(stateCode: "New York")
            .environmentObject(BreweryViewModel())
    }
}
