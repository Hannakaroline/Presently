//
//  ContactPickerView.swift
//  Presently
//
//  Created by Hanna Torales Palacios on 2026/07/09.
//
import ContactsUI
import SwiftUI

struct ContactPickerView: UIViewControllerRepresentable {
    var onSelect: ([BirthdayContact]) -> Void
    func makeUIViewController(context: Context) -> some CNContactPickerViewController {
        let picker = CNContactPickerViewController()
        picker.delegate = context.coordinator
        
        picker.displayedPropertyKeys = [
            CNContactGivenNameKey,
            CNContactFamilyNameKey,
            CNContactBirthdayKey,
            CNContactThumbnailImageDataKey
        ]
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) { }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(onSelect: onSelect)
    }
    
    class Coordinator: NSObject, CNContactPickerDelegate {
        let onSelect: ([BirthdayContact]) -> Void
        
        init(onSelect: @escaping ([BirthdayContact]) -> Void) {
            self.onSelect = onSelect
        }
        
        func contactPicker(_ picker: CNContactPickerViewController, didSelect contacts: [CNContact]) {
            let people = contacts.map { contact in
                BirthdayContact(
                    id: contact.identifier,
                    givenName: contact.givenName,
                    familyName: contact.familyName,
                    birthday: contact.birthday,
                    thumbnailImageData: contact.thumbnailImageData
                )
            }
            onSelect(people)
        }
    }
}
