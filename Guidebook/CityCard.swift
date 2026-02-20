//
//  CityCard.swift
//  Guidebook
//
//  Created by Radu Edward-Andrei on 23.01.2026.
//

import SwiftUI

struct CityCard: View {
    var city: City
    
    var body: some View {
        ZStack {
            Rectangle()
                .background {
                    Image(city.imageName)
                        .resizable()
                        
                }
                .foregroundStyle(.clear)
            
            Rectangle()
                .foregroundStyle(.black)
                .opacity(0.5)
                .cornerRadius(15)
            
            VStack (alignment: .leading) {
                Text(city.name)
                    .font(.largeTitle)
                    .bold()
                
                Spacer()
                
                Text(city.summary)
                    .multilineTextAlignment(.leading)
            }
            .padding()
            .foregroundStyle(.white)
        }
        .frame(height: 400)
    }
}

#Preview {
    CityCard(
        city:  City(
            name: "Tokyo",
            summary: "Tsukiji Market is a major tourist attraction for both domestic and overseas visitors in Tokyo. The area contains retail markets, restaurants, and associated restaurant supply stores.",
            imageName: "tokyo",
            attractions: [Attraction]()
        )
    )
}
