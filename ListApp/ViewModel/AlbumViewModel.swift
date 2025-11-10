//
//  AlbumViewModel.swift
//  ListApp
//
//  Created by Anshika Jain on 10/11/25.
//

import SwiftUI

class AlbumViewModel: ObservableObject {
    @Published var songs: [Song] = []
    @Published var filteredData: [Song] = []
    
    func fetchSongs() {
        self.songs = [
            Song(artistName: "Luna Rivers", title: "Midnight Skies", subtitle: "Lost in the City Lights", image: "https://picsum.photos/200?random=1"),
            Song(artistName: "Luna Stone", title: "Golden Hour", subtitle: "The Calm Before the Dawn", image: "https://picsum.photos/200?random=2"),
            Song(artistName: "Nova Kane", title: "Neon Dreams", subtitle: "Electric Nights in Tokyo", image: "https://picsum.photos/200?random=3"),
            Song(artistName: "The Ember Lines", title: "Fading Echo", subtitle: "Memories in Reverse", image: "https://picsum.photos/200?random=4"),
            Song(artistName: "Marina Vale", title: "Ocean Eyes", subtitle: "A Whisper Beneath the Waves", image: "https://picsum.photos/200?random=5")
        ]
        self.filteredData = songs
    }
    
    func search(text: String) {
        if text.isEmpty {
            self.filteredData = songs
        }
        else {
            let data = songs.filter({$0.artistName.contains(text) || $0.title.contains(text)})
            self.filteredData = data
        }
    }
}
