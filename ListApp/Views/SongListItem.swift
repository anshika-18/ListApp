//
//  SongListItem.swift
//  ListApp
//
//  Created by Anshika Jain on 10/11/25.
//

import SwiftUI
import SDWebImageSwiftUI

struct SongListItem: View {
    var song: Song
    
    var body: some View {
        HStack {
            WebImage(url: URL(string: song.image))
                .resizable()
                .frame(width: 30, height: 30)
            Spacer()
            VStack(alignment: .leading) {
                Text(song.title)
                    .bold()
                Text(song.subtitle)
            }
            Spacer()
            Text(song.artistName)
        }
        .padding(.top, 5)
    }
}
