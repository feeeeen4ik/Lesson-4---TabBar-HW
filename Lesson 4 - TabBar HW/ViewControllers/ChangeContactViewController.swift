//
//  ChangeContactViewController.swift
//  Lesson 4 - TabBar HW
//
//  Created by Феликс on 02.10.2025.
//

import UIKit

class ChangeContactViewController: UIViewController {
    
    @IBOutlet weak var contactNameTextField: UITextField!
    @IBOutlet weak var contactPhoneNumberTextField: UITextField!
    
    var contact: Contact!
    var contactIndex: Int!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        contactNameTextField.text = contact.name
        contactPhoneNumberTextField.text = contact.phoneNumber
    }
    
    @IBAction func changeContact(_ sender: Any) {
        do {
            if let data = UserDefaults.standard.data(forKey: "contacts") {
                var contactsArray = try JSONDecoder().decode([Contact].self, from: data)
                
                contactsArray[contactIndex].name = contactNameTextField.text ?? ""
                contactsArray[contactIndex].phoneNumber = contactPhoneNumberTextField.text ?? ""
                
                let encodeData = try? JSONEncoder().encode(contactsArray)
                
                UserDefaults.standard.set(encodeData, forKey: "contacts")
            }
        } catch {
            print("Ошибка при обновлении: \(error)")
        }
        
        if let tabBar = self.tabBarController {
            for (index, controller) in tabBar.viewControllers!.enumerated() {
                if controller is UINavigationController {
                    tabBar.selectedIndex = index
                    navigationController?.popToRootViewController(animated: true)
                }
            }
        }
    }
}
