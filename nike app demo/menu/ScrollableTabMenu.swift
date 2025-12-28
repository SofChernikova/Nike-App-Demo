

import Foundation
import UIKit

class ScrollableTabMenu: UIView {
    
    private var titles: [String] = [] {
        didSet {
            setupButtons()
        }
    }
    private var buttons: [UIButton] = []
    private var indicator: UIView = UIView()
    private var indicatorWidthConstraint: NSLayoutConstraint?
    private var indicatorLeadingConstraint: NSLayoutConstraint?
    
    var onTabSelected: ((Int, String) -> Void)?

    
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()
    
    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.spacing = 0
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    init(titles: [String]) {
        self.titles = titles
        super.init(frame: .zero)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    private func setup() {
        self.backgroundColor = .systemBackground
        
        // Тень
        self.layer.masksToBounds = false
        self.layer.shadowColor = UIColor.systemGray3.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 1)
        self.layer.shadowOpacity = 1.0
        self.layer.shadowRadius = 0.0
        
        // Добавляем ScrollView
        self.addSubview(scrollView)
        scrollView.addSubview(stackView)
        
        // Ограничения для ScrollView
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: self.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            
            stackView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            stackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            stackView.heightAnchor.constraint(equalTo: scrollView.heightAnchor),
        
        ])
        scrollView.isUserInteractionEnabled = true
        
        stackView.layoutMargins = .zero
        stackView.isLayoutMarginsRelativeArrangement = false

        
        setupButtons()
    }
    
    private func setupButtons() {
        // Очистка
        buttons.forEach { $0.removeFromSuperview() }
        buttons.removeAll()
        
        // Добавляем кнопки
        for (index, title) in titles.enumerated() {
            let button = UIButton(type: .custom)
            button.backgroundColor = .clear
            button.setTitle(title, for: .normal)
            button.setTitleColor(.systemGray, for: .normal)
            button.setTitleColor(.black, for: .selected)
            button.titleLabel?.font = .systemFont(ofSize: 20)
            button.titleLabel?.sizeToFit()
            button.tag = index
            button.addTarget(self, action: #selector(tabTapped(_:)), for: .touchUpInside)
            button.translatesAutoresizingMaskIntoConstraints = false
            stackView.addArrangedSubview(button)
            buttons.append(button)
        }
        
        // Ширина кнопок — равномерно, но не меньше определенного значения
        for button in buttons {
            button.widthAnchor.constraint(greaterThanOrEqualToConstant: 100).isActive = true
        }
    }
    
    func clearSelection() {
        buttons.forEach { $0.isSelected = false }
    }
    
    @objc private func tabTapped(_ sender: UIButton) {
        
        buttons.forEach { $0.isSelected = false }
        sender.isSelected = true
        
        // Вызываем обратный вызов
        let index = sender.tag
        onTabSelected?(index, titles[index])

        // Анимируем прокрутку к кнопке
        var rect = sender.frame
        rect.origin.x -= 16 // небольшой отступ слева
        rect.origin.x = clamp(rect.origin.x, low: 0, high: scrollView.contentSize.width - scrollView.bounds.width)
        scrollView.scrollRectToVisible(rect, animated: true)
    }
    
    private func clamp<T: Comparable>(_ value: T, low: T, high: T) -> T {
        return min(max(value, low), high)
    }

}

