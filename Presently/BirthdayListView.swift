//
//  BirthdayListView.swift
//  Presently
//
//  Created by Hanna Torales Palacios on 2026/07/13.
//

import SwiftUI

struct BirthdayListView: View {
    var store: BirthdayStore
    
    var body: some View {
        let withBirthdays = store.contactsWithBirthdays
        let withoutBirthdays = store.contactsWithoutBirthdays
        
        List {
            if withBirthdays.isEmpty == false {
                Section {
                    ForEach(withBirthdays) { contact in
                        BirthdayRowView(contact: contact) {
                            store.delete(contact)
                        }
                    }
                }
            }
            
            if withoutBirthdays.isEmpty == false {
                Section("Birthday not set") {
                    ForEach(withBirthdays) { contact in
                        BirthdayRowView(contact: contact) {
                            store.delete(contact)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    BirthdayListView(store: BirthdayStore())
}
