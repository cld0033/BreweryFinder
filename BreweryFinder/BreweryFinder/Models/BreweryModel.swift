//
//  BreweryModel.swift
//  BreweryFinder
//
//  Created by Chester Davidson on 4/5/26.
//

import Foundation

struct BreweryModel : Codable, Identifiable {
    var id : String
    var name : String
    var brewery_type : String
    var street : String?
    var city : String
    var state : String
    var postal_code : String
    
    var phone : String?
    var website_url : String?
    
}
