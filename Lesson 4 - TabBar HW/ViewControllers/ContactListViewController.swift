//
//  ContactListViewController.swift
//  Lesson 4 - TabBar HW
//
//  Created by Феликс on 02.10.2025.
//

import UIKit

class ContactListViewController: UITableViewController {
    
    var contacts: [Contact] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    override func viewWillAppear(_ animated: Bool) {
        do {
            if let data = UserDefaults.standard.data(forKey: "contacts") {
                let decodedContacts = try JSONDecoder().decode([Contact].self, from: data)
                
                contacts = decodedContacts
                saveContacts()
                tableView.reloadData()
            }
        } catch {
            print("Uncodable error \(error)")
        }
    }
    
    func saveContacts() {
        do {
            let encodedContacts = try JSONEncoder().encode(contacts)
            UserDefaults.standard.set(encodedContacts, forKey: "contacts")
        } catch {
            print("Uncodable error \(error)")
        }
    }

    // MARK: - Table view data source

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        contacts.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ContactCell", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = contacts[indexPath.row].name
        content.secondaryText = contacts[indexPath.row].phoneNumber
        cell.contentConfiguration = content

        return cell
    }
    
    
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            
            contacts.remove(at: indexPath.row)
            saveContacts()
            
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            
        }
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = storyboard?.instantiateViewController(identifier: "ChangeContactVC") as! ChangeContactViewController
        vc.contact = contacts[indexPath.row]
        vc.contactIndex = indexPath.row
        navigationController?.show(vc, sender: self)
        
    }

}
