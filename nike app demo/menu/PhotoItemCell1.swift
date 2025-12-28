

import Foundation
import UIKit

class PhotoItemCell1: UICollectionViewCell {
    static let reuseIdentifier = "PhotoItemCell"
    
    let imageView = UIImageView()
    let label = UILabel()
    
    // Затемняющий слой
    let overlayView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = false
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        
        label.textAlignment = .center
        label.textColor = .white
        label.font = UIFont.boldSystemFont(ofSize: 23)
        label.numberOfLines = 0
        
        contentView.addSubview(imageView)
        contentView.addSubview(overlayView) // Добавляем поверх imageView
        contentView.addSubview(label)
        
        bringSubviewToFront(overlayView)
        bringSubviewToFront(label)
        
        // Установим базовые констрейнты (обновляются в setTextPosition)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        label.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            // overlayView точно повторяет imageView
            overlayView.topAnchor.constraint(equalTo: imageView.topAnchor),
            overlayView.leadingAnchor.constraint(equalTo: imageView.leadingAnchor),
            overlayView.trailingAnchor.constraint(equalTo: imageView.trailingAnchor),
            overlayView.bottomAnchor.constraint(equalTo: imageView.bottomAnchor)
        ])
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) not implemented")
    }
    
    func setTextPosition(_ position: TextPosition) {
        switch position {
        case .underImage:
            // Текст под картинкой
            NSLayoutConstraint.deactivate([
                label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
            ])
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
                label.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 8)
            ])
            
        case .centeredInImage:
            // Текст по центру картинки
            NSLayoutConstraint.deactivate([
                label.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 8)
            ])
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
            ])
        }
    }
}

