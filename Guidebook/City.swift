//
//  City.swift
//  Guidebook
//
//  Created by Radu Edward-Andrei on 21.01.2026.
//

import Foundation

struct City: Identifiable, Decodable {
    
    let id: UUID = UUID()
    var name: String
    var summary: String
    var imageName: String
    var attractions: [Attraction]
}
