//
//  ContentView.swift
//  Presently
//
//  Created by Hanna Torales Palacios on 2026/07/08.
//

import SwiftUI

struct ContentView: View {
    @State private var store = BirthdayStore()
    
    var body: some View {
        NavigationStack {
            Group {
                if store.contacts.isEmpty {
                    ContentUnavailableView {
                        Label("Choose Contacts", systemImage: "gift")
                        
                    } description: {
                        Text("Select the people whose birthday you want to remember.")
                    }
                } else {
                    List(store.contacts) { contact in
                        BirthdayRowView(contact: contact) {
                            store.delete(contact)
                        }
                        
                    }
                }
            }
            .navigationTitle("Presently")
        }
    }
}

#Preview {
    ContentView()
}
