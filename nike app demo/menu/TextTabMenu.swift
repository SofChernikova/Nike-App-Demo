
import Foundation
import UIKit

class TextTabMenu: UIView {
    
    private var titles: [String] = []
    
    private var buttons: [UIButton] = []
    private var indicator: UIView = UIView()
    private var indicatorWidthConstraint: NSLayoutConstraint?
    private var indicatorLeadingConstraint: NSLayoutConstraint?
    
    init(titles: [String]) {
        self.titles = titles
        super.init(frame: .zero)
        setup()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        self.backgroundColor = .systemBackground
        // Добавляем нижнюю границу
        self.layer.masksToBounds = false
        self.layer.shadowColor = UIColor.systemGray3.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 1)
        self.layer.shadowOpacity = 1.0
        self.layer.shadowRadius = 0.0

        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.spacing = 0
        stackView.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(stackView)

        // Indicator (полоска снизу)
        indicator.backgroundColor = .black
        indicator.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(indicator)

        // Ограничения
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: self.topAnchor),
            stackView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: self.trailingAnchor),

            indicator.heightAnchor.constraint(equalToConstant: 2),
            indicator.bottomAnchor.constraint(equalTo: self.bottomAnchor)
        ])

        indicatorWidthConstraint = indicator.widthAnchor.constraint(equalToConstant: 0)
        indicatorLeadingConstraint = indicator.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 0)

        indicatorWidthConstraint?.isActive = true
        indicatorLeadingConstraint?.isActive = true

        // Создание кнопок
        for (index, title) in titles.enumerated() {
            let button = UIButton(type: .custom)
            button.backgroundColor = .clear
            button.setTitle(title, for: .normal)
            button.setTitleColor(.systemGray, for: .normal)
            button.setTitleColor(.black, for: .selected) // Черный при выборе
            button.titleLabel?.font = .systemFont(ofSize: 20)
            button.titleLabel?.sizeToFit() // чтобы можно было измерить текст
            button.tag = index
            button.addTarget(self, action: #selector(tabTapped(_:)), for: .touchUpInside)
            button.translatesAutoresizingMaskIntoConstraints = false
            stackView.addArrangedSubview(button)
            buttons.append(button)
        }
    }

    @objc private func tabTapped(_ sender: UIButton) {
        // Сброс состояния
        buttons.forEach { $0.isSelected = false }
        sender.isSelected = true
        updateIndicatorPosition(for: sender)
    }

    private func updateIndicatorPosition(for button: UIButton) {
        // Вычисляем ширину текста
        guard let text = button.titleLabel?.text,
              let font = button.titleLabel?.font else { return }

        let attributes = [NSAttributedString.Key.font: font]
        let size = (text as NSString).size(withAttributes: attributes)

        // Анимируем передвижение индикатора
        UIView.animate(withDuration: 0.3) {
            self.indicatorWidthConstraint?.constant = size.width
            self.indicatorLeadingConstraint?.constant = button.frame.origin.x + (button.bounds.width - size.width) / 2
            self.layoutIfNeeded()
        }
    }

}

