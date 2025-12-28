

import Foundation
import UIKit

class ProfileViewController: UIViewController {
    
    let footer = FooterView()
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        footer.updateButtonStates(current: 4)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        print("ProfileViewController")
        
        footer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(footer)
        
        NSLayoutConstraint.activate([
            footer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            footer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            footer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            footer.heightAnchor.constraint(equalToConstant: 81)
        ])
        
        guard let image = UIImage(named: "Profile1") else {
            print("Image not found")
            return
        }
        
        let imageView = UIImageView(image: image)
        imageView.contentMode = .scaleToFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(imageView)
        
        NSLayoutConstraint.activate([
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: -5),
            imageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 90),
            imageView.widthAnchor.constraint(equalToConstant: 204),
            imageView.heightAnchor.constraint(equalToConstant: 323)
        ])
        
        guard let image3 = UIImage(named: "Profile2") else {
            print("Image not found")
            return
        }
        
        let imageView3 = UIImageView(image: image3)
        imageView3.contentMode = .scaleToFill
        imageView3.clipsToBounds = true
        imageView3.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(imageView3)
        
        NSLayoutConstraint.activate([
            
            imageView3.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 0),
            imageView3.topAnchor.constraint(equalTo: view.topAnchor, constant: 90),
            imageView3.widthAnchor.constraint(equalToConstant: 204),
            imageView3.heightAnchor.constraint(equalToConstant: 204)
        ])
        
        guard let image2 = UIImage(named: "Profile4") else {
            print("Image not found")
            return
        }
        
        let imageView2 = UIImageView(image: image2)
        imageView2.contentMode = .scaleToFill
        imageView2.clipsToBounds = true
        imageView2.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(imageView2)
        
        NSLayoutConstraint.activate([
            imageView2.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            imageView2.topAnchor.constraint(equalTo: imageView.bottomAnchor),
            imageView2.widthAnchor.constraint(equalToConstant: 204),
            imageView2.heightAnchor.constraint(equalToConstant: 204)
        ])
        
        guard let image4 = UIImage(named: "Profile3") else {
            print("Image not found")
            return
        }
        
        let imageView4 = UIImageView(image: image4)
        imageView4.contentMode = .scaleToFill
        imageView4.clipsToBounds = true
        imageView4.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(imageView4)
        
        NSLayoutConstraint.activate([
            imageView4.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 0),
            imageView4.topAnchor.constraint(equalTo: imageView3.bottomAnchor, constant: 0),
            imageView4.widthAnchor.constraint(equalToConstant: 204),
            imageView4.heightAnchor.constraint(equalToConstant: 323)
        ])
        
        let label = UILabel()
        label.text = "Welcome to the\nNike App"
        label.font = .systemFont(ofSize: 30)
        label.textColor = .black
        label.numberOfLines = 0 // Разрешаем перенос на любое количество строк
        label.textAlignment = .left
        label.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(label)
        
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            label.topAnchor.constraint(equalTo: imageView4.bottomAnchor, constant: 30)
        ])
    }
}
