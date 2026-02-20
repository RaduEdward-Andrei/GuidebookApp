//
//  Attraction.swift
//  Guidebook
//
//  Created by Radu Edward-Andrei on 21.01.2026.
//

import Foundation

struct Attraction: Identifiable, Decodable {
    
    let id: UUID = UUID()
    var name: String
    var summary: String
    var longDescription: String
    var imageName: String
    var latLong: String
    
}
