

import Foundation

import UIKit

class MyInterestsViewController: UIViewController {
    
    let footer = FooterView()
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        footer.updateButtonStates(current: 0)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        print("MyInterestsViewController")
        
        let separator = UIView()
        separator.backgroundColor = .systemGray4
        separator.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(separator)
        
        let separatorLabel = UILabel()
        separatorLabel.text = "Shop"
        separatorLabel.font = .systemFont(ofSize: 20)
        separatorLabel.textColor = .black
        separatorLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(separatorLabel)
        
        // Привязываем элементы
        NSLayoutConstraint.activate([
            // Привязываем линию к верху экрана с отступом 50
            separator.topAnchor.constraint(equalTo: view.topAnchor, constant: 150),
            separator.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            separator.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            separator.heightAnchor.constraint(equalToConstant: 1),
            
            separatorLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                separatorLabel.bottomAnchor.constraint(equalTo: separator.topAnchor, constant: -8) // 8 пикселей отступа

        ])
        
        footer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(footer)
        
        NSLayoutConstraint.activate([
            footer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            footer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            footer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            footer.heightAnchor.constraint(equalToConstant: 81)
        ])
        
        let tabMenu = TextTabMenu(titles: ["Shop My Interests", "Add Interest"])
        tabMenu.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tabMenu)

        NSLayoutConstraint.activate([
            tabMenu.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tabMenu.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tabMenu.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 157),
            tabMenu.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        let photoScrollView1 = HorizontalPhotoScrollView1(
            imageNames: ["Running", "Running"],
            titles: ["Running", "Running"],
            textPosition: .centeredInImage
        )
        photoScrollView1.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(photoScrollView1)
        
        NSLayoutConstraint.activate([
            photoScrollView1.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            photoScrollView1.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            photoScrollView1.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 200),
            photoScrollView1.heightAnchor.constraint(equalToConstant: 200)
        ])
        
        let label = UILabel()
        label.text = "Recommended for You"
        label.font = .systemFont(ofSize: 25)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        
        
        let photoScrollView2 = HorizontalPhotoScrollView1(
            imageNames: ["BlueSneakers 1", "BlueSneakers 1"],
            titles: ["Running", "Running"],
            textPosition: .underImage
        )
        photoScrollView2.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(photoScrollView2)
        
        NSLayoutConstraint.activate([
            photoScrollView2.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            photoScrollView2.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            photoScrollView2.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 500),
            photoScrollView2.heightAnchor.constraint(equalToConstant: 200),
        
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            label.bottomAnchor.constraint(equalTo: photoScrollView2.topAnchor, constant: -10)
        ])
    }
    
    private func createHeaderLabel(text: String, fontSize: CGFloat) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = UIFont(name: "Inter-Regular_SemiBold", size: fontSize)
        label.textColor = .label
        label.textAlignment = .left
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
}
