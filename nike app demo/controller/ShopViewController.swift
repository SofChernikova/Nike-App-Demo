

import Foundation
import UIKit

class ShopViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        print("ShopViewController")
        
        let footer = FooterView()
        footer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(footer)
        
        NSLayoutConstraint.activate([
            footer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            footer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            footer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            footer.heightAnchor.constraint(equalToConstant: 81)
        ])
        
        let tabMenu = TextTabMenu(titles: ["Men", "Women", "Kids"])
        tabMenu.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tabMenu)

        NSLayoutConstraint.activate([
            tabMenu.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tabMenu.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tabMenu.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 157),
            tabMenu.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        let headerLabel = createHeaderLabel(text: "Must-Haves, Best Sellers & More", fontSize: 23)
        view.addSubview(headerLabel)
        NSLayoutConstraint.activate([
            headerLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 180),
            headerLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            headerLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
        
        let shopLabel = createHeaderLabel(text: "Shop", fontSize: 30)
        view.addSubview(shopLabel)
        NSLayoutConstraint.activate([
            shopLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            shopLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            shopLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
        
        let photoScrollView = HorizontalPhotoScrollView()
        photoScrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(photoScrollView)
        
        NSLayoutConstraint.activate([
            photoScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            photoScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            photoScrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 230),
            photoScrollView.heightAnchor.constraint(equalToConstant: 200)
        ])
        
        let verticalListView = VerticalPhotoListView()
        verticalListView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(verticalListView)

        NSLayoutConstraint.activate([
            verticalListView.topAnchor.constraint(equalTo: photoScrollView.bottomAnchor, constant: 20),
            verticalListView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            verticalListView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            verticalListView.bottomAnchor.constraint(equalTo: footer.topAnchor, constant: -16) 
        ])
        
        setupSearchIcon()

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
    
    private func setupSearchIcon() {
        let searchIcon = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        searchIcon.tintColor = .label
        searchIcon.contentMode = .scaleAspectFit
        searchIcon.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(searchIcon)
        
        NSLayoutConstraint.activate([
            searchIcon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            searchIcon.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            searchIcon.widthAnchor.constraint(equalToConstant: 35),
            searchIcon.heightAnchor.constraint(equalToConstant: 35)
        ])
    }


}
