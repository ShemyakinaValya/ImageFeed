import UIKit

final class SingleImageViewController: UIViewController {
    var image: UIImage? {
        didSet {
            guard isViewLoaded else { return }
            singleImageView.image = image
        }
    }
    @IBOutlet var navigationBackButton: UIButton!
    @IBOutlet private var singleImageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        singleImageView.image = image
    }
    @IBAction func didTapNavigationBackButton(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
}
