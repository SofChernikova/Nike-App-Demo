import Foundation
import UIKit

class BadgeView: UIView {

    private let label = UILabel()

    init(text: String) {
        super.init(frame: .zero)
        setup(text: text)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup(text: "Code")
    }

    private func setup(text: String) {
        backgroundColor = .white
        layer.cornerRadius = 6
        layer.borderWidth = 1.0
        layer.borderColor = UIColor.white.cgColor
        translatesAutoresizingMaskIntoConstraints = false

        label.text = text
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = .black
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: centerXAnchor),
            label.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}
