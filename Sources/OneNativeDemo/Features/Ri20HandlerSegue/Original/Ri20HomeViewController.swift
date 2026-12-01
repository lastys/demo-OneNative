import UIKit

/// ri-20's Home screen, the sample OneNative's ticket 16 is run against (`Ri20Main.storyboard`): a code field that takes only letters and digits, and a Continue button whose segue
/// runs only when the field is not empty (`shouldPerformSegue`). Written for the run, unchanged by OneNative.
class Ri20HomeViewController: UIViewController, UITextFieldDelegate {
    @IBOutlet weak var codeField: UITextField!

    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        return string.rangeOfCharacter(from: CharacterSet.alphanumerics.inverted) == nil
    }

    override func shouldPerformSegue(withIdentifier identifier: String, sender: Any?) -> Bool {
        if identifier == "showDetail" {
            return !(codeField.text ?? "").isEmpty
        }
        return true
    }
}
