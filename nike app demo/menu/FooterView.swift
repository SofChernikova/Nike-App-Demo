

import Foundation
import UIKit

class FooterView: UIView {
    
    // Названия изображений из Assets.xcassets и подписи
    private let iconNames = ["HomeIcon", "GroupIcon", "FavIcon", "BagIcon", "ProfileIcon"]
    private let labels = ["Home", "Shop", "Favourites", "Bag", "Profile"]
    
    // Храним индекс текущей вкладки
    private var currentTabIndex = 0
    
    var onTabSelected: ((Int, String) -> Void)?
    
    private var footerButtons: [UIButton] = []
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupFooter()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupFooter()
    }

    
    private func setupFooter() {
        self.backgroundColor = .systemGray6
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOpacity = 0.1
        self.layer.shadowOffset = .zero
        self.layer.shadowRadius = 5

        let stackView = UIStackView()
        stackView.distribution = .fillEqually
        stackView.axis = .horizontal
        stackView.spacing = 0
        stackView.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: self.topAnchor),
            stackView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: self.trailingAnchor)
        ])

        for index in 0..<iconNames.count {
            let button = UIButton(type: .system)
            button.setContentCompressionResistancePriority(.required, for: .vertical)
            button.heightAnchor.constraint(equalToConstant: 60).isActive = true

            button.tag = index
            button.addTarget(self, action: #selector(iconTapped(_:)), for: .touchUpInside)

            var config = UIButton.Configuration.plain()
            config.title = labels[index]
            config.titleAlignment = .center
            config.imagePlacement = .top
            config.buttonSize = .small

            // Настройка текста
            var attributedString = AttributedString(labels[index])
            attributedString.font = .systemFont(ofSize: 12)
            attributedString.foregroundColor = UIColor.systemGray
            config.attributedTitle = attributedString
            config.titleAlignment = .center

            if let image = UIImage(named: iconNames[index]) {
                let targetSize: CGSize

                switch iconNames[index] {
                case "FavIcon":
                    targetSize = CGSize(width: 39, height: 39)
                case "BagIcon":
                    targetSize = CGSize(width: 32, height: 32)
                case "GroupIcon":
                    targetSize = CGSize(width: 31, height: 31)
                default:
                    targetSize = CGSize(width: 30, height: 30)
                }

                let resizedImage = image.resizedImage(to: targetSize)
                config.image = resizedImage?.withRenderingMode(.alwaysTemplate)
            }

            switch iconNames[index] {
            case "GroupIcon":
                config.imagePadding = 5
            case "FavIcon":
                config.imagePadding = -1
            case "HomeIcon":
                config.imagePadding = 6
            case "BagIcon":
                config.imagePadding = 7
            case "ProfieIcon":
                config.imagePadding = 9
            default:
                config.imagePadding = 8
            }
             // Отступ между иконкой и текстом
            config.imagePlacement = .top // Иконка сверху

            // Размер кнопки
            config.buttonSize = .small

            button.configuration = config
            button.tintColor = .systemGray

            stackView.addArrangedSubview(button)
            footerButtons.append(button)
        }
    }
    
    func clearSelection() {
        footerButtons.forEach { $0.isSelected = false }
        
        // Восстанавливаем цвета текста и иконок на дефолтные
        for (index, button) in footerButtons.enumerated() {
            button.tintColor = .systemGray
            
            if let config = button.configuration {
                var attributedTitle = AttributedString(labels[index])
                attributedTitle.font = .systemFont(ofSize: 12)
                attributedTitle.foregroundColor = .systemGray
                
                var newConfig = config
                newConfig.attributedTitle = attributedTitle
                button.configuration = newConfig
            }
        }
    }
    
    
    @objc private func iconTapped(_ sender: UIButton) {
        guard let viewController = self.parentViewController else {
            print("Не могу получить UIViewController")
            return
        }
        print("Нажата иконка: \(labels[sender.tag])")
        
        let index = sender.tag
        onTabSelected?(index, labels[index])
        
        currentTabIndex = index
        
        updateButtonStates(current: nil)
        
        // Проверяем, нажата ли вкладка "Home"
        if labels[index] == "Home" {
            print("мы тут")
            let secondVC = MyInterestsViewController()
            secondVC.modalPresentationStyle = .fullScreen
            viewController.present(secondVC, animated: true)
        }
        
        // Проверяем, нажата ли вкладка "Profile"
        if labels[index] == "Profile" {
            print("мы Profile")
            let secondVC = ProfileViewController()
            secondVC.modalPresentationStyle = .fullScreen
            viewController.present(secondVC, animated: true)
        }
    }
    
    func updateButtonStates(current: Int?) {
        print(currentTabIndex)
        let currentTabIndex = current ?? currentTabIndex
        print(currentTabIndex)
        
        for (index, button) in footerButtons.enumerated() {
            let isTapped = index == currentTabIndex
            
            button.tintColor = isTapped ? .black : .systemGray

            if let config = button.configuration {
                var attributedTitle = AttributedString(labels[index])
                attributedTitle.font = .systemFont(ofSize: 12)
                attributedTitle.foregroundColor = isTapped ? .black : .systemGray
                var newConfig = config
                newConfig.attributedTitle = attributedTitle
                button.configuration = newConfig
            }
        }
    }

}
