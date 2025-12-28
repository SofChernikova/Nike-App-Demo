

import Foundation
import UIKit

class PhotoItemCell: UICollectionViewCell {
        
        static let reuseIdentifier = "PhotoItemCell"
        
        let imageView: UIImageView = {
            let iv = UIImageView()
            iv.contentMode = .scaleAspectFill // Вписывает картинку, обрезая края
            iv.clipsToBounds = true          // Обрезает то, что выходит за рамки
            return iv
        }()
        
        let label: UILabel = {
            let lbl = UILabel()
            lbl.textAlignment = .left
            lbl.font = UIFont(name: "Inter-Regular_SemiBold", size: 18)
            lbl.textColor = .label
            return lbl
        }()
        
        override init(frame: CGRect) {
            super.init(frame: frame)
            setupViews()
        }
        
        required init?(coder: NSCoder) {
            fatalError("init(coder:) not implemented")
        }
        
        private func setupViews() {
            let stackView = UIStackView(arrangedSubviews: [imageView, label])
            stackView.axis = .vertical
            stackView.spacing = -45
            stackView.translatesAutoresizingMaskIntoConstraints = false
            
            contentView.addSubview(stackView)
            
            NSLayoutConstraint.activate([
                stackView.topAnchor.constraint(equalTo: contentView.topAnchor),
                stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
                stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
                stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
                
                imageView.heightAnchor.constraint(equalToConstant: 220)
            ])
        }
    }



