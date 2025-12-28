

import Foundation
import UIKit

class VerificationCodeField: PaddedTextField, UITextFieldDelegate {

    private let refreshButton = UIButton(type: .system)

    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        self.delegate = self
        // Настройка поля ввода
        borderStyle = .none
        font = UIFont.systemFont(ofSize: 16)
        textColor = .black
        textAlignment = .left
        translatesAutoresizingMaskIntoConstraints = false

        layer.borderColor = UIColor.black.cgColor
        layer.borderWidth = 1.3
        layer.cornerRadius = 8
        clipsToBounds = true

        refreshButton.setImage(UIImage(systemName: "arrow.clockwise"), for: .normal)
        refreshButton.tintColor = .systemGray
        refreshButton.contentMode = .scaleAspectFit
        refreshButton.imageView?.contentMode = .scaleAspectFit
        refreshButton.frame = CGRect(x: 0, y: 0, width: 24, height: 24)
        refreshButton.imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 8)
        refreshButton.addTarget(self, action: #selector(refreshTapped), for: .touchUpInside)
        refreshButton.isUserInteractionEnabled = true

        rightView = refreshButton
        rightViewMode = .always
    }
    
    // Позволяем кнопке получать тапы
    override func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
        let rightViewRect = self.rightView?.frame ?? .zero
        return rightViewRect.contains(point)
    }

    @objc func refreshTapped() {
        let code = (0..<6).map { _ in String(Int.random(in: 0...9)) }.joined()
        self.text = code
    }

    // Запрещаем ввод текста
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        return false
    }
}


