//
//  EntryViewController.swift
//  tasks
//
//  Created by Ali Hader on 12/08/2025.
//

import UIKit

class EntryViewController: UIViewController ,UITextFieldDelegate {

    
    @IBOutlet var field: UITextField!
    
    var update: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Safety check for outlet connection
        guard field != nil else {
            print("ERROR: field outlet is not connected!")
            return
        }

        field.delegate = self
        field.placeholder = "Enter task..."

        // Set up navigation bar
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Save", style: .done, target: self, action: #selector(saveTask))

        print("EntryViewController loaded successfully")
    }
    
//    func textFieldShouldReturn(_ textField: UITextField){
//        
//        saveTask()
//        
//    return true
//    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
     //   saveTask()
        return true
    }
    @IBAction func saveTask() {
        guard let text = field.text, !text.isEmpty else {
            print("Text field is empty")
            return
        }

        guard let count = UserDefaults.standard.value(forKey: "count") as? Int else {
            print("Could not get count from UserDefaults")
            return
        }

        let newCount = count + 1

       // UserDefaults.standard.set(newCount, forKey: "count")
       // UserDefaults.standard.set(text, forKey: "task_\(newCount)")

        print("Saved task: \(text) with count: \(newCount)")

        update?()
        navigationController?.popViewController(animated: true)
    }

}
