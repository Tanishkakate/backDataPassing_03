//
//  ViewController.swift
//  backDataPassing_03
//
//  Created by Macintosh on 11/12/25.
//

import UIKit

class ViewController: UIViewController,backDataProtocol{ // conform protocol
    
    @IBOutlet weak var usernameLabel: UILabel!
    var reuseIdentifierSecondViewController = "SecondViewController"
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func btnNextClicked(_ sender: Any){
        let secondViewController = self.storyboard?.instantiateViewController(withIdentifier: reuseIdentifierSecondViewController) as! SecondViewController
        
        secondViewController.delegate1 = self
        navigationController?.pushViewController(secondViewController, animated: true)
    }

    func backDataPass(username: String){
        self.usernameLabel.text = username
    }

}

