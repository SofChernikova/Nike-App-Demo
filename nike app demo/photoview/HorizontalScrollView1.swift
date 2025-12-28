

import Foundation

import UIKit

// MARK: - Тип для расположения текста
enum TextPosition {
    case underImage
    case centeredInImage
}

class HorizontalPhotoScrollView1: UIView, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    private var imageNames: [String]
    private var titles: [String]
    private var textPosition: TextPosition
    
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
    
    init(imageNames: [String], titles: [String], textPosition: TextPosition, frame: CGRect = .zero) {
        self.imageNames = imageNames
        self.titles = titles
        self.textPosition = textPosition
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        self.imageNames = []
        self.titles = []
        self.textPosition = .underImage
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(PhotoItemCell1.self, forCellWithReuseIdentifier: PhotoItemCell1.reuseIdentifier)
        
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
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PhotoItemCell1.reuseIdentifier, for: indexPath) as! PhotoItemCell1
        
        cell.imageView.image = UIImage(named: imageNames[indexPath.row])
        cell.label.text = titles[indexPath.row]
        cell.label.sizeToFit()
        
        // Обновляем расположение текста
        cell.setTextPosition(textPosition)
        
        return cell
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
}
