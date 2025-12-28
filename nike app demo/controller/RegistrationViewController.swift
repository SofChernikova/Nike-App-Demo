

import Foundation
import UIKit

class RegistrationViewController: UIViewController {
    
    private let nameField = createTextField()
    private let surnameField = createTextField()
    private let passwordField = createTextField()
    private let eyeButton = createEyeButton()
    private let dateField = createTextField()
    private let codeField = VerificationCodeField()
    
    private let datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .wheels
        picker.maximumDate = Date()
        picker.locale = Locale(identifier: "ru_RU")
        return picker
    }()
    
    private let calendarButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "calendar"), for: .normal)
        button.tintColor = .systemGray
        button.imageView?.contentMode = .scaleAspectFit
        button.contentHorizontalAlignment = .trailing
        button.imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 10)
        return button
    }()
    
    private var isPasswordVisible = false
    
    private let criteriaStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let lengthCriteriaLabel = createCriteriaLabel("✓ Minimum of 8 characters")
    private let complexityCriteriaLabel = createCriteriaLabel("✓ Uppercase, lowercase letters and one number")
    
    private static func createCriteriaLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.textColor = .red
        label.font = UIFont.systemFont(ofSize: 12)
        return label
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // Добавляем стек с правилами
        criteriaStackView.addArrangedSubview(lengthCriteriaLabel)
        criteriaStackView.addArrangedSubview(complexityCriteriaLabel)
        view.addSubview(criteriaStackView)
        
        let imageView = UIImageView()
        imageView.image = UIImage(named: "NikeJackdaw")?.withRenderingMode(.alwaysTemplate)
        imageView.tintColor = .black
        imageView.contentMode = .scaleAspectFit
        imageView.alpha = 1.0
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(imageView)
        
        // Устанавливаем ограничения
        NSLayoutConstraint.activate([
            imageView.widthAnchor.constraint(equalToConstant: 160.35),
            imageView.heightAnchor.constraint(equalToConstant: 90.81),
            imageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 78),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0)
        ])
        
        let label = UILabel()
        label.text = "Now let's make you a\nNike Member."
        label.font = .systemFont(ofSize: 30)
        label.textColor = .black
        label.numberOfLines = 0
        label.textAlignment = .left
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 35),
            label.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 0)
        ])
        
        let emailLabel = UILabel()
        emailLabel.text = "We've sent a code to\njohn.mobbin1@gmail.com"
        emailLabel.font = .systemFont(ofSize: 15)
        emailLabel.textColor = .black
        emailLabel.numberOfLines = 0
        emailLabel.textAlignment = .left
        emailLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(emailLabel)
        NSLayoutConstraint.activate([
            emailLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 35),
            emailLabel.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 10)
        ])
        
        setupUI()
    }
    
    private func setupUI() {
        // Имя
        nameField.placeholder = "Name"
        nameField.frame = CGRect(x: 35, y: 433, width: 143, height: 53)
        nameField.borderStyle = .none
        nameField.layer.borderColor = UIColor.black.cgColor
        nameField.layer.borderWidth = 1.3
        nameField.layer.cornerRadius = 8
        nameField.clipsToBounds = true
        view.addSubview(nameField)
        
        // Фамилия
        surnameField.placeholder = "Surname"
        surnameField.frame = CGRect(x: 193, y: 433, width: 150, height: 53)
        surnameField.borderStyle = .none
        surnameField.layer.borderColor = UIColor.black.cgColor
        surnameField.layer.borderWidth = 1.3
        surnameField.layer.cornerRadius = 8
        surnameField.clipsToBounds = true
        view.addSubview(surnameField)
        
        // Пароль
        passwordField.placeholder = "Password"
        passwordField.textContentType = .password
        passwordField.frame = CGRect(x: 35, y: 519, width: 308, height: 53)
        passwordField.borderStyle = .none
        passwordField.layer.borderColor = UIColor.black.cgColor
        passwordField.layer.borderWidth = 1.3
        passwordField.layer.cornerRadius = 8
        passwordField.clipsToBounds = true
        passwordField.isSecureTextEntry = true
        passwordField.rightView = eyeButton
        passwordField.rightViewMode = .always
        view.addSubview(passwordField)
        
        dateField.placeholder = "Date Of Birth"
        dateField.borderStyle = .none // убираем стандартную рамку
        dateField.textAlignment = .left
        dateField.font = UIFont.systemFont(ofSize: 16)
        dateField.textColor = .black
        dateField.translatesAutoresizingMaskIntoConstraints = false
        
        // Настройка кастомной рамки и скругления
        dateField.layer.borderColor = UIColor.black.cgColor
        dateField.layer.borderWidth = 1.3
        dateField.layer.cornerRadius = 8
        dateField.clipsToBounds = true
        
        // Настройка поля ввода
        dateField.rightView = calendarButton
        dateField.rightViewMode = .always
        dateField.inputView = UIView() // отключаем стандартную клавиатуру
        view.addSubview(dateField)
        
        eyeButton.addTarget(self, action: #selector(togglePasswordVisibility), for: .touchUpInside)
        passwordField.addTarget(self, action: #selector(validatePassword), for: .editingChanged)
        
        // Добавляем действие на нажатие
        let tap = UITapGestureRecognizer(target: self, action: #selector(showDatePicker))
        dateField.addGestureRecognizer(tap)
        
        NSLayoutConstraint.activate([
            dateField.widthAnchor.constraint(equalToConstant: 308),
            dateField.heightAnchor.constraint(equalToConstant: 53),
            dateField.topAnchor.constraint(equalTo: view.topAnchor, constant: 652),
            dateField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 35)
        ])
        
        // Расположение
        NSLayoutConstraint.activate([
            criteriaStackView.topAnchor.constraint(equalTo: passwordField.bottomAnchor, constant: 8),
            criteriaStackView.leadingAnchor.constraint(equalTo: passwordField.leadingAnchor),
            criteriaStackView.trailingAnchor.constraint(equalTo: passwordField.trailingAnchor)
        ])
        
        view.addSubview(codeField)
        
        NSLayoutConstraint.activate([
            codeField.widthAnchor.constraint(equalToConstant: 308),
            codeField.heightAnchor.constraint(equalToConstant: 53),
            codeField.topAnchor.constraint(equalTo: view.topAnchor, constant: 350),
            codeField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 35)
        ])
        
        // Генерируем начальный код при старте
        codeField.refreshTapped()
        
        let code = BadgeView(text: "Code")
        view.addSubview(code)
        
        NSLayoutConstraint.activate([
            code.widthAnchor.constraint(equalToConstant: 40),
            code.heightAnchor.constraint(equalToConstant: 20),
            code.topAnchor.constraint(equalTo: codeField.topAnchor, constant: -10),
            code.leadingAnchor.constraint(equalTo: codeField.leadingAnchor, constant: 10)
        ])
        
        let name = BadgeView(text: "Name")
        view.addSubview(name)
        
        NSLayoutConstraint.activate([
            name.widthAnchor.constraint(equalToConstant: 40),
            name.heightAnchor.constraint(equalToConstant: 20),
            name.topAnchor.constraint(equalTo: nameField.topAnchor, constant: -10),
            name.leadingAnchor.constraint(equalTo: nameField.leadingAnchor, constant: 10)
        ])
        
        let surname = BadgeView(text: "Surname")
        view.addSubview(surname)
        
        NSLayoutConstraint.activate([
            surname.widthAnchor.constraint(equalToConstant: 60),
            surname.heightAnchor.constraint(equalToConstant: 20),
            surname.topAnchor.constraint(equalTo: surnameField.topAnchor, constant: -10),
            surname.leadingAnchor.constraint(equalTo: surnameField.leadingAnchor, constant: 10)
        ])
        
        let password = BadgeView(text: "Password")
        view.addSubview(password)
        
        NSLayoutConstraint.activate([
            password.widthAnchor.constraint(equalToConstant: 65),
            password.heightAnchor.constraint(equalToConstant: 20),
            password.topAnchor.constraint(equalTo: passwordField.topAnchor, constant: -10),
            password.leadingAnchor.constraint(equalTo: passwordField.leadingAnchor, constant: 10)
        ])
        
        let loginButton = createButton(text: "Done", color: .white)
        view.addSubview(loginButton)
        
        NSLayoutConstraint.activate([
            loginButton.widthAnchor.constraint(equalToConstant: 80),
            loginButton.heightAnchor.constraint(equalToConstant: 35),
            loginButton.topAnchor.constraint(equalTo: dateField.bottomAnchor, constant: 20),
            loginButton.trailingAnchor.constraint(equalTo: dateField.trailingAnchor, constant: 0)
        ])
        loginButton.addTarget(self, action: #selector(getStarted), for: .touchUpInside)
        
        
    }
    
    @objc private func togglePasswordVisibility() {
        isPasswordVisible.toggle()
        passwordField.isSecureTextEntry = !isPasswordVisible
        eyeButton.setImage(UIImage(systemName: isPasswordVisible ? "eye" : "eye.slash"), for: .normal)
    }
    
    @objc private func validatePassword() {
        guard let password = passwordField.text else { return }
        
        // Проверяем условия
        let isLengthValid = password.count >= 8
        let hasUpperAndLowerAndNumber = password.range(of: "(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)", options: .regularExpression) != nil
        
        // Обновляем цвет критериев
        lengthCriteriaLabel.textColor = isLengthValid ? .green : .red
        complexityCriteriaLabel.textColor = hasUpperAndLowerAndNumber ? .green : .red
    }
    
    private func isValidPassword(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[a-z])(?=.*[A-Z]).{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: password)
    }
    
    @objc private func showDatePicker() {
        let alert = UIAlertController(
            title: nil,
            message: "\n\n\n\n\n",
            preferredStyle: .actionSheet
        )
        
        datePicker.frame = CGRect(x: -80, y: 0, width: 500, height: 162)
        alert.view.addSubview(datePicker)
        
        alert.addAction(UIAlertAction(title: "Готово", style: .default, handler: { _ in
            self.updateDateField()
        }))
        
        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel))
        
        present(alert, animated: true)
    }
    
    private func updateDateField() {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        dateField.text = formatter.string(from: datePicker.date)
    }
    
    // === Статические методы ===
    
    static func createTextField() -> PaddedTextField {
        let textField = PaddedTextField()
        textField.autocorrectionType = .no
        textField.autocapitalizationType = .none
        textField.font = UIFont.systemFont(ofSize: 16)
        textField.returnKeyType = .done
        textField.clearButtonMode = .whileEditing
        textField.textAlignment = .left
        textField.textColor = .black
        return textField
    }
    
    static func createEyeButton() -> UIButton {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "eye.slash"), for: .normal)
        button.tintColor = .systemGray
        button.contentMode = .scaleAspectFit
        button.imageView?.contentMode = .scaleAspectFit
        button.frame = CGRect(x: 0, y: 0, width: 24, height: 24)
        button.imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 10)
        return button
    }
    
    func createButton(
        text: String,
        color: UIColor) -> UIButton {
            
            let button = UIButton()
            button.translatesAutoresizingMaskIntoConstraints = false
            
            let buttonFont: UIFont
            if let interMedium = UIFont(name: "Inter-Regular_Medium", size: 15) {
                buttonFont = interMedium
            } else {
                buttonFont = UIFont.systemFont(ofSize: 15)
            }
            
            let titleColor: UIColor = color == .black ? .white : .black
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.alignment = .center
            
            let attributes: [NSAttributedString.Key: Any] = [
                .font: buttonFont,
                .foregroundColor: titleColor,
                .paragraphStyle: paragraphStyle
            ]
            let attributedTitle = NSAttributedString(string: text, attributes: attributes)
            
            button.setAttributedTitle(attributedTitle, for: .normal)
            button.backgroundColor = color
            button.layer.cornerRadius = 8
            button.layer.borderWidth = 1.3 // увеличенная толщина для видимости
            button.layer.borderColor = UIColor.black.cgColor
            
            // Чтобы скругление и рамка отображались корректно
            button.clipsToBounds = true
            button.alpha = 1.0
            
            return button
        }
    
    @objc private func getStarted() {
        let secondVC = GetStartedViewController()
        secondVC.modalPresentationStyle = .fullScreen
        present(secondVC, animated: true)
    }
    
}


