//
//  ContentView.swift
//  MovieSearch
//
//  Created by Miguel Ponce on 31/03/26.
//
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Inicio", systemImage: "house") }
            
            MovieListView(type: .popularMovies)
                .tabItem { Label("Películas", systemImage: "popcorn") }
            
            MovieListView(type: .popularTVShows)
                .tabItem { Label("Series", systemImage: "tv") }
        }
    }
}
