//
//  ViewController.swift
//  Lesson 4 - TabBar HW
//
//  Created by Феликс on 02.10.2025.
//

import UIKit

class CreateContactViewController: UIViewController {
    
    @IBOutlet weak var contactNameTextField: UITextField!
    @IBOutlet weak var contactNumberTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    
    @IBAction func createContact(_ sender: Any) {
        let contactName = contactNameTextField.text ?? ""
        let contactNamber = contactNumberTextField.text ?? ""
        
        let newContact = Contact(name: contactName, phoneNumber: contactNamber)
        
        do {
            if let data = UserDefaults.standard.data(forKey: "contacts") {
                var contactsArray = try JSONDecoder().decode([Contact].self, from: data)
                
                contactsArray.append(newContact)
                
                let encodedData = try JSONEncoder().encode(contactsArray)
                
                UserDefaults.standard.set(encodedData, forKey: "contacts")
            } else {
                let encodedData = try JSONEncoder().encode([newContact])
                
                UserDefaults.standard.set(encodedData, forKey: "contacts")
            }
        } catch {
            print("Unable to encode \(error)")
        }
        
        contactNameTextField.text = ""
        contactNumberTextField.text = ""
        
        if let tabBarController = self.tabBarController {
            for (index, controller) in tabBarController.viewControllers!.enumerated() {
                if controller is UINavigationController {
                    tabBarController.selectedIndex = index
                }
            }
        }
    }

}

