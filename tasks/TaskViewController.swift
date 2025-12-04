//
//  TaskViewController.swift
//  tasks
//
//  Created by Ali Hader on 12/08/2025.
//

import UIKit

class TaskViewController: UIViewController {

    @IBOutlet var label: UILabel!
    var task: String?
    var taskIndex: Int?
    var updateCallback: (() -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Set up the UI
        title = "Task Details"
        label.text = task
        label.numberOfLines = 0 // Allow multiple lines

        // Add delete button
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .trash,
            target: self,
            action: #selector(deleteTask)
        )

        print("TaskViewController loaded with task: \(task ?? "nil")")
    }

    @objc func deleteTask() {
        guard let taskIndex = taskIndex else {
            print("No task index provided")
            return
        }

        // Get current count
        guard let count = UserDefaults.standard.value(forKey: "count") as? Int else {
            print("Could not get count from UserDefaults")
            return
        }

        // Remove the specific task
        UserDefaults.standard.removeObject(forKey: "task_\(taskIndex)")

        // Shift all tasks after this one down by one position
        for i in taskIndex..<count {
            if let nextTask = UserDefaults.standard.value(forKey: "task_\(i + 1)") as? String {
               // UserDefaults.standard.set(nextTask, forKey: "task_\(i)")
            } else {
               // UserDefaults.standard.removeObject(forKey: "task_\(i)")
            }
        }

        // Update count
        let newCount = count - 1
        UserDefaults.standard.set(newCount, forKey: "count")

        print("Deleted task at index \(taskIndex), new count: \(newCount)")

        // Call update callback to refresh the main list
        updateCallback?()

        // Go back to previous screen
        navigationController?.popViewController(animated: true)
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
