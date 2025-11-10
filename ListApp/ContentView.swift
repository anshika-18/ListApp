//
//  ContentView.swift
//  ListApp
//
//  Created by Anshika Jain on 10/11/25.
//

import SwiftUI
import SDWebImageSwiftUI


struct ContentView: View {
    @StateObject var viewModel: AlbumViewModel = AlbumViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                SearchView { text in
                    viewModel.search(text: text)
                }
                .padding(.top, 5)
                ScrollView {
                    VStack {
                        ForEach(viewModel.filteredData, id: \.self) { song in
                            NavigationLink(value: song) {
                                SongListItem(song: song)
                                    .padding(.horizontal, 0)
                            }
                            .buttonStyle(.plain)
                            Divider()
                        }
                    }
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("Albums")
            .navigationDestination(for: Song.self) { song in
                SongDetailView(song: song)
            }
            .onAppear {
                viewModel.fetchSongs()
            }
        }
    }
}

#Preview {
    ContentView()
}
