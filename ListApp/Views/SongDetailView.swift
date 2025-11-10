//
//  SongDetailView.swift
//  ListApp
//
//  Created by Anshika Jain on 10/11/25.
//

import SwiftUI
import SDWebImageSwiftUI

struct SongDetailView: View {
    var song: Song
    
    var body: some View {
        VStack {
            WebImage(url: URL(string: song.image))
                .resizable()
                .scaledToFit()
                .frame(width: 200)
            Text(song.title)
                .bold()
                .foregroundColor(Color.blue)
            Text(song.subtitle)
            Spacer()
        }
    }
}
