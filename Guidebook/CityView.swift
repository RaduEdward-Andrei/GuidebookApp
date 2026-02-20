//
//  ContentView.swift
//  Guidebook
//
//  Created by Radu Edward-Andrei on 21.01.2026.
//

import SwiftUI

struct CityView: View {
    
    @State var cities: [City] = [City]()
    var dataService: DataService = DataService()
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack {
                    ForEach(cities) { city in
                        NavigationLink {
                            AttractionView(city: city)
                        } label: {
                            CityCard(city: city)
                                .padding(.bottom, 20)
                        }
                    }
                }
            }
            .padding(.horizontal)
        }
        .ignoresSafeArea()
        .onAppear {
            cities = dataService.getFileData()
        }
    }
}

#Preview {
    CityView()
}
