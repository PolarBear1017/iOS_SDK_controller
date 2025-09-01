//
//  ViewController.swift
//  iOS_SDK_controller
//
//  Created by Hui Fan on 2025/9/1.
//

import UIKit
import AVKit
import SafariServices

class ViewController: UIViewController {

    @IBOutlet weak var phoneNumberTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    // AVPlayerViewController
    @IBAction func playVideo(_ sender: Any) {
        if let url = URL(string: "https://video-ssl.itunes.apple.com/apple-assets-us-std-000001/Video128/v4/ac/7c/62/ac7c6274-60ea-5b7c-4c99-f08d78bfe574/mzvf_484000410198456586.640x352.h264lc.U.p.m4v") {
            let player = AVPlayer(url: url)
            let playerViewController = AVPlayerViewController()
            playerViewController.player = player
            present(playerViewController, animated: true) {
                player.play()
            }
        }
    }
    
    // SFSafariViewController
    @IBAction func showWebsite(_ sender: Any) {
        if let url = URL(string: "https://www.apple.com/") {
            let showWebsiteController = SFSafariViewController(url: url)
            present(showWebsiteController, animated: true)
        }
    }
    
    // 顯示警告訊息和選單的 UIAlertController
    @IBAction func confirmPhoneNumber(_ sender: Any) {
        if phoneNumberTextField.text?.isEmpty == true {
            let alertController = UIAlertController(title: "Error", message: "Please input phone number", preferredStyle: .alert)
            let okAction = UIAlertAction(title: "OK", style: .default)
            alertController.addAction(okAction)
            present(alertController, animated: true)
        }
        else {
            let alertController = UIAlertController(title: "Confirm", message: "Are you sure to call \(phoneNumberTextField.text ?? "")?", preferredStyle: .alert)
            let okAction = UIAlertAction(title: "OK", style: .default) { (_) in
                print("Call \(self.phoneNumberTextField.text ?? "")")
//                if let url = URL(string: "tel://\(self.phoneNumberTextField.text ?? "")") {
//                    UIApplication.shared.open(url)
//                }
            }
            alertController.addAction(okAction)
            let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
            alertController.addAction(cancelAction)
            present(alertController, animated: true)
        }
    }
    
    @IBAction func logIn(_ sender: Any) {
        let logInController = UIAlertController(title: "Log In", message: "Please input your phone number and password", preferredStyle: .alert)
        logInController.addTextField { textField in
            textField.placeholder = "Phone Number"
            textField.keyboardType = UIKeyboardType.phonePad
        }
        
        logInController.addTextField { textField in
            textField.placeholder = "Password"
            textField.isSecureTextEntry = true
        }
        
        let logInAction = UIAlertAction(title: "Log In", style: .default) { [unowned logInController] _ in    // 必須加上 capture list [unowned controller]，避免 reference cycle 造成的記憶體問題。
            let phoneNumber = logInController.textFields?[0].text
            let password = logInController.textFields?[1].text
            print(phoneNumber ?? "", password ?? "")
        }
        logInController.addAction(logInAction)
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        logInController.addAction(cancelAction)
        
        present(logInController, animated: true)

    }
    
    // 由下而上彈出的選單視窗，iOS26 後視窗顯示在中間。
    @IBAction func chooseLevel(_ sender: Any) {
        let levelController = UIAlertController(title: "Choose Level", message: nil, preferredStyle: .actionSheet)
        let levels = ["Easy", "Medium", "Hard"]
        for level in levels {
            let action = UIAlertAction(title: level, style: .default) { action in
                print("Choose \(action.title!)")
            }
            levelController.addAction(action)
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        levelController.addAction(cancelAction)
        
        present(levelController, animated: true)
    }
    
}

#Preview {
    let storyboard = UIStoryboard(name: "Main", bundle: nil)
    return storyboard.instantiateViewController(withIdentifier: "ViewController")
}
