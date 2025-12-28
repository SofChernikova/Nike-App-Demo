
import UIKit

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        for family in UIFont.familyNames {
            print("Family: $family)")
            for name in UIFont.fontNames(forFamilyName: family) {
                print(name)
            }
        }
        
        setupBackgroundImage(on: view, imageNamed: "WomenInLeggings")
        
        createGradientView(on: view, top: 287)
        
        setupLabel(on: view, text: "Nike App\nBringing Nike Members the best products, inspiration and stories in sport.")
        
        jackdaw(on: view)
        
        createButton(
            on: view,
            text: "Sign In",
            color: .black,
            rect: CGRect(x: 190, y: 694, width: 158, height: 50))
        
        let clickBtn = createButton(
            on: view,
            text: "Join Us",
            color: .white,
            rect: CGRect(x: 19, y: 694, width: 158, height: 50))
        // Добавляем действие на нажатие
        clickBtn.addTarget(self, action: #selector(registration), for: .touchUpInside)
    }
    
    func setupBackgroundImage(on view: UIView, imageNamed name: String) {
        let backgroundImageView = UIImageView()
        
        backgroundImageView.image = UIImage(named: name)
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.frame = view.bounds
        backgroundImageView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        
        view.insertSubview(backgroundImageView, at: 0)
    }
    
    func setupLabel(on view: UIView, text: String) {
        let mainLabel: UILabel = UILabel()
        
        mainLabel.text = text
        mainLabel.numberOfLines = 0
        mainLabel.lineBreakMode = .byWordWrapping
        mainLabel.textAlignment = .left
        mainLabel.font = UIFont(name: "Inter-Regular_SemiBold", size: 30)
        mainLabel.textColor = .white
        
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineHeightMultiple = 1.1
        
        let letterSpacing = (mainLabel.font.pointSize * -0.02) // letter-spacing: -3.5%
        
        let attributes: [NSAttributedString.Key: Any] = [
            .font: mainLabel.font!,
            .foregroundColor: mainLabel.textColor!,
            .paragraphStyle: paragraphStyle,
            .kern: letterSpacing
        ]
        
        mainLabel.attributedText = NSAttributedString(string: mainLabel.text!, attributes: attributes)
        
        let labelWidth: CGFloat = 310
        let labelHeight: CGFloat = 200
        let labelX: CGFloat = 17
        let labelY: CGFloat = 466
        
        mainLabel.frame = CGRect(x: labelX, y: labelY, width: labelWidth, height: labelHeight)
        
        view.addSubview(mainLabel)
    }
    
    func createGradientView(on view: UIView, top: Double) {
        let gradientView = UIView(frame: CGRect(
            x: 0,
            y: top,
            width: UIScreen.main.bounds.width,
            height: UIScreen.main.bounds.height - top))
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = gradientView.bounds
        gradientLayer.colors = [
            UIColor.clear.cgColor,
            UIColor.black.cgColor,
            UIColor.black.cgColor
        ]
        
        gradientLayer.locations = [0.0, 0.8, 1.0]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0) // сверху
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)   // внизу
        
        gradientView.layer.addSublayer(gradientLayer)
        view.addSubview(gradientView)
    }
    
    func jackdaw(on view: UIView) {
        let imageView = UIImageView(frame: CGRect(x: -30, y: 343, width: 233, height: 132))
        imageView.image = UIImage(named: "NikeJackdaw")

        imageView.contentMode = .scaleAspectFit
        imageView.alpha = 1.0
        imageView.transform = .identity
        view.addSubview(imageView)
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
  
            let titleColor: UIColor = color == .black ? .white : .black
            
            // Настройка межстрочного интервала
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
            button.layer.cornerRadius = 25.0
            button.layer.borderWidth = 1.0
            button.layer.borderColor = UIColor.white.cgColor
            button.alpha = 1.0
            view.addSubview(button)
            
            return button
        }
    
    @objc private func registration() {
        let secondVC = RegistrationViewController()
        secondVC.modalPresentationStyle = .automatic // Не на весь экран
        present(secondVC, animated: true)
    }
    
}

