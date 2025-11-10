//
//  SearchView.swift
//  ListApp
//
//  Created by Anshika Jain on 10/11/25.
//

import SwiftUI

struct SearchView: View {
    @State var searchText: String = ""
    var search: (String) -> Void
    var body: some View {
        TextField("Enter search text ...", text: $searchText)
            .onChange(of: searchText) { a, b in
                search(searchText)
            }
    }
}
