

import Foundation
import UIKit

class HorizontalPhotoScrollView: UIView, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    private let imageNames = ["BestSellers", "Featured"] // имена изображений в Assets
    private let titles = ["Best Sellers", "Featured in Nike Air"]

    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 220, height: 300)
        layout.minimumLineSpacing = 16
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false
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
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(PhotoItemCell.self, forCellWithReuseIdentifier: PhotoItemCell.reuseIdentifier)
        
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
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let viewController = self.parentViewController else {
            print("Не могу получить UIViewController")
            return
        }

        let imageName = imageNames[indexPath.row]
        
        if imageName == "BestSellers" {
            let nextVC = BestCellersController()
            nextVC.modalPresentationStyle = .fullScreen
            viewController.present(nextVC, animated: true)
        }
    }

    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PhotoItemCell.reuseIdentifier, for: indexPath) as! PhotoItemCell

        cell.imageView.image = UIImage(named: imageNames[indexPath.row])
        cell.label.text = titles[indexPath.row]
        cell.label.sizeToFit()

        return cell
    }
}

