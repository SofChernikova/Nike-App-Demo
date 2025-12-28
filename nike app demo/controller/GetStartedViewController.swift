

import Foundation
import UIKit

class GetStartedViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let gradientColors: [UIColor] = [
            UIColor(hex: "#232625"),
            UIColor(hex: "#5D5F5F"),
            UIColor(hex: "#27292A"),
        ]
        
        setGradientBackground(for: view, colors: gradientColors)
        
        createImage(
            on: view,
            frame: CGRect(
                x: 183,
                y: 633,
                width: 219,
                height: 306),
            name: "ParkingWomen",
        contentMode: .scaleAspectFill)
        createImage(
            on: view,
            frame: CGRect(
                x: -5,
                y: 725,
                width: 170,
                height: 150),
            name: "PinkSneakers",
            contentMode: .scaleAspectFill)
        createImage(
            on: view,
            frame: CGRect(
                x: 0,
                y: 419,
                width: 165,
                height: 290),
            name: "YellowWomen",
            contentMode: .scaleAspectFill)
        createImage(
            on: view,
            frame: CGRect(
                x: 183,
                y: 418,
                width: 144,
                height: 200),
            name: "Men",
            contentMode: .scaleAspectFill)
        createImage(
            on: view,
            frame: CGRect(
                x: UIScreen.main.bounds.width - 60,
                y: 418,
                width: 65,
                height: 200),
            name: "Eggs",
            contentMode: .scaleAspectFill)
        createImage(
            on: view,
            frame: CGRect(
                x: 14,
                y: 221,
                width: 150,
                height: 183),
            name: "BlackWomen",
            contentMode: .scaleAspectFill)
        createImage(
            on: view,
            frame: CGRect(
                x: 183,
                y: 104,
                width: 204,
                height: 302),
            name: "BlueSneakers",
            contentMode: .scaleAspectFill)
        createImage(
            on: view,
            frame: CGRect(
                x: 14,
                y: 0,
                width: 150,
                height: 210),
            name: "BlackSneakers",
            contentMode: .scaleAspectFill)
        
        createGradientView(on: view, top: 0)
        
        setupLabel(on: view, text: "To personalize your experience and connect you to sport, we've got a few questions for you.")
        
        let clickBtn = createButton(
            on: view,
            text: "Get Started",
            color: .white,
            rect: CGRect(
                x: UIScreen.main.bounds.width / 2 - 158 / 2,
                y: 694,
                width: 158,
                height: 50))
        // Добавляем действие на нажатие
        clickBtn.addTarget(self, action: #selector(didTapButton), for: .touchUpInside)
    }
    
    func setGradientBackground(for view: UIView, colors: [UIColor]) {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = view.bounds
        gradientLayer.colors = colors.map { $0.cgColor }
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0) // сверху
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)   // внизу
        gradientLayer.cornerRadius = view.layer.cornerRadius // если у view есть cornerRadius
        
        // Убедимся, что градиент слой под всеми элементами
        view.layer.insertSublayer(gradientLayer, at: 0)
    }
    
    func createGradientView(on view: UIView, top: Double) {
        let gradientView = UIView(frame: CGRect(
            x: 0,
            y: top,
            width: UIScreen.main.bounds.width,
            height: UIScreen.main.bounds.height - top))
        
        gradientView.backgroundColor = .clear
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = gradientView.bounds
        gradientLayer.colors = [
            UIColor.black.cgColor,
            UIColor.black.withAlphaComponent(0.3).cgColor,
            UIColor.black.cgColor
        ]
        
        gradientLayer.locations = [0.0, 0.65, 1.0]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)
        
        gradientView.layer.addSublayer(gradientLayer)
        
        // Добавляем поверх всех других подвьюшек
        view.addSubview(gradientView)
        view.bringSubviewToFront(gradientView) // <-- ключевая строка
    }

    func createImage(
        on view: UIView,
        frame: CGRect,
        name: String,
        contentMode: UIView.ContentMode) {
            
        let imageView = UIImageView(frame: frame)
        
        // Устанавливаем изображение (замените "your_image_name" на имя вашего изображения из Assets)
        imageView.image = UIImage(named: name)
        
        // Убедимся, что изображение отображается
        imageView.contentMode = contentMode // или .scaleAspectFill / .scaleToFill
        imageView.alpha = 1.0 // 100% непрозрачность
        imageView.transform = .identity // угол 0 градусов (по умолчанию)
        imageView.layer.cornerRadius = 8.0
        imageView.clipsToBounds = true

        
        // Добавляем на экран
        view.addSubview(imageView)
    }
    
    func setupLabel(on view: UIView, text: String) {
        let mainLabel: UILabel = UILabel()
        
        mainLabel.text = text
        mainLabel.numberOfLines = 0 // Разрешить многострочный текст
        mainLabel.lineBreakMode = .byWordWrapping
        mainLabel.textAlignment = .left
        mainLabel.font = UIFont(name: "Inter-Regular_SemiBold", size: 30)
        mainLabel.textColor = .white
        
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineHeightMultiple = 1.1 // line-height: 118%
        
        let letterSpacing = (mainLabel.font.pointSize * -0.02) // letter-spacing: -3.5%
        
        let attributes: [NSAttributedString.Key: Any] = [
            .font: mainLabel.font!,
            .foregroundColor: mainLabel.textColor!,
            .paragraphStyle: paragraphStyle,
            .kern: letterSpacing
        ]
        
        mainLabel.attributedText = NSAttributedString(string: mainLabel.text!, attributes: attributes)
        
        // 2. Настройка размеров и позиции
        let labelWidth: CGFloat = 342
        let labelHeight: CGFloat = 195
        let labelX: CGFloat = 24
        let labelY: CGFloat = 100
        
        mainLabel.frame = CGRect(x: labelX, y: labelY, width: labelWidth, height: labelHeight)
        
        // 3. Добавление на экран
        view.addSubview(mainLabel)
    }
    
    func createButton(
        on view: UIView,
        text: String,
        color: UIColor,
        rect: CGRect) -> UIButton {
            
            let button = UIButton(frame: rect)
            
            let buttonFont: UIFont
                if let interMedium = UIFont(name: "Inter-Regular_Medium", size: 18) {
                    buttonFont = interMedium
                } else {
                    buttonFont = UIFont.systemFont(ofSize: 16)
                }
            
            // Устанавливаем цвет текста по условию
            let titleColor: UIColor = color == .black ? .white : .black
            
            // 2. Настройка межстрочного интервала
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.alignment = .center
            
            // 4. Создание атрибутов
            let attributes: [NSAttributedString.Key: Any] = [
                .font: buttonFont,
                .foregroundColor: titleColor,
                .paragraphStyle: paragraphStyle
            ]
            
            // 5. Создание атрибутной строки
            let attributedTitle = NSAttributedString(string: text, attributes: attributes)
            
            // 6. Установка текста на кнопку
            button.setAttributedTitle(attributedTitle, for: .normal)
            
            // Цвет фона кнопки
            button.backgroundColor = color
            
            // Радиус скругления
            button.layer.cornerRadius = 25.0
            
            // Граница (border)
            button.layer.borderWidth = 1.0
            button.layer.borderColor = UIColor.white.cgColor // можно изменить на нужный цвет
            
            // Непрозрачность
            button.alpha = 1.0
            
            // Добавляем на экран
            view.addSubview(button)
            return button
        }
    
    @objc private func didTapButton() {
        let secondVC = ShopViewController()
        secondVC.modalPresentationStyle = .fullScreen // или .automatic
        present(secondVC, animated: true)
    }
}

