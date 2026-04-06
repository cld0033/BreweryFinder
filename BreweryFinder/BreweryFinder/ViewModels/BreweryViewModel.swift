//
//  BreweryViewModel.swift
//  BreweryFinder
//
//  Created by Chester Davidson on 4/5/26.
//

import Foundation

class BreweryViewModel : ObservableObject {
    @Published var localBreweries : [BreweryModel] = []
    @Published var isLoading = false
    
    @MainActor
    func fetchBreweries(state: String) async {
        self.isLoading = true
        self.localBreweries.removeAll()
        
        let baseUrl = "https://api.openbrewerydb.org/v1/breweries"
        
        guard var components = URLComponents(string : baseUrl) else { return }
        components.queryItems = [
            URLQueryItem(name: "by_state", value: state),
            URLQueryItem(name: "per_page", value: "200")]
        
        guard let url = components.url else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let decodedBreweries = try JSONDecoder().decode([BreweryModel].self, from: data)
           
            let filtered = decodedBreweries.filter {
                $0.brewery_type == "micro" || $0.brewery_type == "nano"
            }
            
           
            self.localBreweries = filtered
            self.isLoading = false
        } catch {
            print("Decoding error: \(error)")
            self.isLoading = false
        }
    }
    

}
