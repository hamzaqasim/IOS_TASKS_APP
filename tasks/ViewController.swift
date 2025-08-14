//
//  ViewController.swift
//  tasks
//
//  Created by Ali Hader on 12/08/2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet  var tableView: UITableView!
var tasks = [String]()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Set navigation title
        title = "Tasks"

        // Set up table view
        tableView.delegate = self
        tableView.dataSource = self

        // Setup UserDefaults
        if !UserDefaults.standard.bool(forKey: "setup") {
            UserDefaults.standard.set(true, forKey: "setup")
            UserDefaults.standard.set(0, forKey: "count")
        }

        // Load tasks
        updateTasks()

        print("ViewController loaded successfully")
    }
    
    @IBAction func didTapAdd() {
        guard let storyboard = storyboard else {
            print("Storyboard not found")
            return
        }

        guard let vc = storyboard.instantiateViewController(withIdentifier: "entry") as? EntryViewController else {
            print("Could not instantiate EntryViewController")
            return
        }

        vc.title = "New Task"
        vc.update = {
            DispatchQueue.main.async {
                self.updateTasks()
            }
        }

        navigationController?.pushViewController(vc, animated: true)
    }

    
    
    func updateTasks() {
        tasks.removeAll()

        guard let count = UserDefaults.standard.value(forKey: "count") as? Int else {
            print("No count found in UserDefaults")
            return
        }

        print("Loading \(count) tasks from UserDefaults")

        for x in 0..<count {
            if let task = UserDefaults.standard.value(forKey: "task_\(x+1)") as? String {
                tasks.append(task)
            }
        }

        print("Loaded \(tasks.count) tasks: \(tasks)")
        tableView.reloadData()
    }
    
 

}

extension ViewController:  UITableViewDelegate {
  
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        // Navigate to TaskViewController to show task details
        guard let storyboard = storyboard else {
            print("Storyboard not found")
            return
        }

        guard let taskVC = storyboard.instantiateViewController(withIdentifier: "task") as? TaskViewController else {
            print("Could not instantiate TaskViewController")
            return
        }

        // Pass the selected task and its index
        taskVC.task = tasks[indexPath.row]
        taskVC.taskIndex = indexPath.row + 1 // UserDefaults uses 1-based indexing
        taskVC.updateCallback = {
            DispatchQueue.main.async {
                self.updateTasks()
            }
        }

        print("Navigating to task: \(tasks[indexPath.row]) at index: \(indexPath.row + 1)")
        navigationController?.pushViewController(taskVC, animated: true)
    }
    
    
    
    
}

extension ViewController:  UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = tasks[indexPath.row]
        return cell
    }
    
}

