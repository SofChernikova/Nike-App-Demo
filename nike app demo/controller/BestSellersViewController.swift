

import Foundation

import UIKit

class BestCellersController: UIViewController {
    
    private var contentView: UIScrollView?
    
    var imageNames = ["SoldOut1", "SoldOut2", "SoldOut3", "SoldOut4"]
    var texts = [
        "Sold Out\nNike Elite Pro\nBasketball Backpack\n(32L)\n3 Colours\nUS$85",
        "Sold Out\nNike Elite Pro\nBasketball Backpack\n(32L)\n3 Colours\nUS$85",
        "Sold Out\nNike Elite Pro\nBasketball Backpack\n(32L)\n3 Colours\nUS$85",
        "Sold Out\nNike Elite Pro\nBasketball Backpack\n(32L)\n3 Colours\nUS$85"
    ]
    
    var sellerImages = ["Bestsellers1", "Bestsellers2", "Bestsellers3", "Bestsellers4"]
    var textSellers = [
        "Bestseller\nNike Therma\nMen’s Pullover Training\nHoodie\nUS$33.97",
        "Bestseller\nNike Therma\nMen’s Pullover Training\nHoodie\nUS$33.97",
        "Bestseller\nNike Therma\nMen’s Pullover Training\nHoodie\nUS$33.97",
        "Bestseller\nNike Therma\nMen’s Pullover Training\nHoodie\nUS$33.97"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        print("BestCellersController")
        
        let footer = FooterView()
        footer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(footer)
        
        NSLayoutConstraint.activate([
            footer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            footer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            footer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            footer.heightAnchor.constraint(equalToConstant: 81)
        ])
        
        let tabMenu = ScrollableTabMenu(titles: ["All", "Tops & T-Shirts", "Socks", "Accessories & Equipment"])
        tabMenu.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tabMenu)
        
        // Создаем разделительную линию
        let separator = UIView()
        separator.backgroundColor = .systemGray4
        separator.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(separator)
        
        // 2. Создаем текст над полоской
        let separatorLabel = UILabel()
        separatorLabel.text = "Best Sellers"
        separatorLabel.font = .systemFont(ofSize: 20)
        separatorLabel.textColor = .black
        separatorLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(separatorLabel)

        NSLayoutConstraint.activate([
            tabMenu.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tabMenu.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tabMenu.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 157),
            tabMenu.heightAnchor.constraint(equalToConstant: 50),
            
            separator.topAnchor.constraint(equalTo: tabMenu.topAnchor, constant: -30),
            separator.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            separator.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            separator.heightAnchor.constraint(equalToConstant: 1) // толщина линии

        ])
        
        NSLayoutConstraint.activate([
            // Привязываем текст НАД полоской, по центру
            separatorLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            separatorLabel.bottomAnchor.constraint(equalTo: separator.topAnchor, constant: -8) // 8pt от полоски вверх
        ])

        let scrollView = UIScrollView()
        scrollView.isHidden = true
        self.contentView = scrollView
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        
        let spacing: CGFloat = 10
        
        // Создаем контейнер для контента
        let contentStackView = UIStackView()
        contentStackView.axis = .vertical
        contentStackView.spacing = spacing
        contentStackView.distribution = .equalSpacing
        contentStackView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentStackView)
        
        // Привязываем scrollView
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor, constant: 165),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: footer.topAnchor)
        ])
        
        let padding: CGFloat = 16 // Отступ слева и справа

        NSLayoutConstraint.activate([
            contentStackView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentStackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: padding),
            contentStackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -padding),
            contentStackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            
            // Зафиксируем ширину, чтобы учитывать padding
            contentStackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -2 * padding)
        ])
        
        tabMenu.onTabSelected = { index, title in
            if title == "Accessories & Equipment" {
                
                for arrangedSubview in contentStackView.arrangedSubviews {
                    contentStackView.removeArrangedSubview(arrangedSubview)
                    arrangedSubview.removeFromSuperview()
                }
                
                self.addRows(contentStackView: contentStackView, imageNames: self.imageNames, texts: self.texts, orangeWord: "Sold Out")
                self.showContent()
            } else {
                self.hideContent()
            }
            print("Очистка выделения")
            
            footer.clearSelection()
        }
        
        footer.onTabSelected = { index, title in
            if title == "Shop" {
                for arrangedSubview in contentStackView.arrangedSubviews {
                    contentStackView.removeArrangedSubview(arrangedSubview)
                    arrangedSubview.removeFromSuperview()
                }
                
                self.addRows(contentStackView: contentStackView, imageNames: self.sellerImages, texts: self.textSellers, orangeWord: "Bestseller")
                self.showContent()
            } else {
                self.hideContent()
            }
            tabMenu.clearSelection()
        }
    }
    
    func addRows(contentStackView: UIStackView, imageNames: [String], texts: [String], orangeWord: String) {
        let imageSize = CGSize(width: 165, height: 167)
        let spacing: CGFloat = 10 // Расстояние между картинками
        
        // Создаём строки
        let row1 = UIStackView()
        row1.axis = .horizontal
        row1.spacing = spacing
        row1.distribution = .equalSpacing
        
        let row2 = UIStackView()
        row2.axis = .horizontal
        row2.spacing = spacing
        row2.distribution = .equalSpacing
        
        contentStackView.addArrangedSubview(row1)
        contentStackView.addArrangedSubview(row2)
        
        // Добавляем элементы
        for i in 0..<4 {
            let container = UIStackView()
            container.axis = .vertical
            container.spacing = 5
            container.alignment = .leading
            
            let imageView = UIImageView()
            imageView.image = UIImage(named: imageNames[i])
            imageView.contentMode = .scaleAspectFit
            imageView.widthAnchor.constraint(equalToConstant: imageSize.width).isActive = true
            imageView.heightAnchor.constraint(equalToConstant: imageSize.height).isActive = true
            
            let label = UILabel()
            label.text = texts[i]
            label.numberOfLines = 0
            label.font = UIFont.systemFont(ofSize: 16)
            label.textColor = .black
            label.textAlignment = .left
            
            let attributedText = makeAttributedString(from: texts[i], orangeWord: orangeWord)
            label.attributedText = attributedText
            
            container.addArrangedSubview(imageView)
            container.addArrangedSubview(label)
            
            if i < 2 {
                row1.addArrangedSubview(container)
            } else {
                row2.addArrangedSubview(container)
            }
        }
    }
    
    func showContent() {
        contentView?.isHidden = false
    }

    func hideContent() {
        contentView?.isHidden = true
    }
    
    private func makeAttributedString(from text: String, orangeWord: String) -> NSAttributedString {
        let attributedString = NSMutableAttributedString(string: text)
        let orangeColor = UIColor.orange

        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 2
        attributedString.addAttribute(.paragraphStyle, value: paragraphStyle, range: NSRange(location: 0, length: attributedString.length))

        let words = text.split(separator: "\n")
        var location = 0

        for word in words {
            if String(word) == orangeWord {
                attributedString.addAttribute(.foregroundColor, value: orangeColor, range: NSRange(location: location, length: orangeWord.count))
            }
            location += word.count + 1 // +1 для символа новой строки
        }

        return attributedString
    }

}
