//
//  SongModel.swift
//  ListApp
//
//  Created by Anshika Jain on 10/11/25.
//

struct Song: Codable, Hashable {
    let artistName: String
    let title: String
    let subtitle: String
    let image: String
}
