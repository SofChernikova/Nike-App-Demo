

import Foundation
import UIKit

class VerticalPhotoListView: UIView, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    private let imageNames = ["NewFeatured", "BestSellers"]
    private let titles = ["New & Featured", "Подпись 2"]

    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = CGSize(width: UIScreen.main.bounds.width - 32, height: 200)
        layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        layout.minimumLineSpacing = -30

        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .systemBackground
        cv.showsVerticalScrollIndicator = false
        cv.register(PhotoItemCellVertical.self, forCellWithReuseIdentifier: PhotoItemCellVertical.reuseIdentifier)
        cv.dataSource = self
        cv.delegate = self
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        self.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: self.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: self.trailingAnchor)
        ])
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imageNames.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PhotoItemCellVertical.reuseIdentifier, for: indexPath) as! PhotoItemCellVertical

        
        // Если это вторая ячейка (index 1), рисуем серый прямоугольник
        if indexPath.row == 1 {
            cell.imageView.image = nil
            cell.imageView.backgroundColor = .systemGray2
            cell.label.text = "Shoes"
            cell.label.textAlignment = .left
            
            // Устанавливаем картинку поверх
            cell.topImageView.image = UIImage(named: "TopImage")
            cell.topImageView.isHidden = false
        } else {
            // Обычная ячейка
            cell.imageView.backgroundColor = nil
            cell.imageView.image = UIImage(named: imageNames[indexPath.row])
            cell.label.text = titles[indexPath.row]
            cell.label.textAlignment = .left
            
            // Показываем затемнение только на первой ячейке
            cell.overlayView.isHidden = (indexPath.row != 0)
        }

        return cell
    
    }
}
