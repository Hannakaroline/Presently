//
//  BirthdayStore.swift
//  Presently
//
//  Created by Hanna Torales Palacios on 2026/07/08.
//

import Foundation
@Observable @MainActor
class BirthdayStore {
    var contacts = [BirthdayContact]()
    
    func add(_ newContacts: [BirthdayContact]) {
        guard newContacts.isEmpty == false else { return }
        contacts.append(contentsOf: newContacts)
    }
    
    func delete(_ contact: BirthdayContact) {
        contacts.removeAll { $0.id == contact.id }
    }
}
