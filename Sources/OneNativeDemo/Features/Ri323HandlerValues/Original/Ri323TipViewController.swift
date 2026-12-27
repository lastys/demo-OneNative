import UIKit

/// ri-323's Tip screen, the sample OneNative's ticket 323 is run against (`Ri323Main.storyboard`): the shapes of Odysee's Support, Wallet and Channel editor handlers. A segmented control picks an amount,
/// "Other" shows a field for one's own; the button's title shows the amount through a number formatter; "more" shows a breakdown; a button shows and hides an arranged view of a stack.
/// Written for the run, unchanged by OneNative.
class Ri323TipViewController: UIViewController {
    @IBOutlet var tipValueSegment: UISegmentedControl!
    @IBOutlet var tipValueField: UITextField!
    @IBOutlet var tipButton: UIButton!
    @IBOutlet var breakdownLabel: UILabel!
    @IBOutlet var moreLabel: UILabel!
    @IBOutlet var optionalFieldsContainer: UILabel!
    @IBOutlet var toggleOptionalFieldsButton: UIButton!

    var tipCreditAmount: Decimal = 5
    var breakdownVisible = false

    override func viewDidLoad() {
        super.viewDidLoad()
        checkCreditAmount()
    }

    func checkCreditAmount() {
        segmentValueChanged(tipValueSegment)
    }

    @IBAction func segmentValueChanged(_ sender: UISegmentedControl) {
        let custom = tipValueSegment.selectedSegmentIndex == 3
        tipValueField.isHidden = !custom
        if !custom {
            tipValueField.text = ""
        }
        switch tipValueSegment.selectedSegmentIndex {
        case 0:
            tipCreditAmount = 5
        case 1:
            tipCreditAmount = 25
        case 2:
            tipCreditAmount = 1000
        default:
            tipCreditAmount = 0
            tipValueField.becomeFirstResponder()
        }

        if tipCreditAmount == 0 {
            tipButton.setTitle(NSLocalizedString("Tip credits", comment: ""), for: .normal)
            return
        }

        let currencyFormatter = Ri323Helper.currencyFormatter
        tipButton.setTitle(
            String(
                format: NSLocalizedString("Tip %@ credits", comment: ""),
                currencyFormatter.string(for: tipCreditAmount as NSDecimalNumber) ?? ""
            ),
            for: .normal
        )
    }

    @IBAction func tipFieldTextChanged(_ sender: UITextField) {
        if tipValueSegment.selectedSegmentIndex != 3 {
            return
        }

        if let tipString = tipValueField.text,
           let inputAmount = Decimal(string: tipString)
        {
            let currencyFormatter = Ri323Helper.currencyFormatter
            tipButton.setTitle(
                String(
                    format: NSLocalizedString(inputAmount == 1 ? "Tip %@ credit" : "Tip %@ credits", comment: ""),
                    currencyFormatter.string(for: inputAmount as NSDecimalNumber?) ?? ""
                ),
                for: .normal
            )
        }
    }

    @IBAction func moreTapped(_ sender: Any) {
        breakdownVisible = !breakdownVisible
        breakdownLabel.isHidden = !breakdownVisible
        moreLabel.text = breakdownVisible ? "less" : "more"
    }

    @IBAction func toggleOptionalFieldsTapped(_ sender: Any) {
        if optionalFieldsContainer.isHidden {
            optionalFieldsContainer.isHidden = false
            toggleOptionalFieldsButton.setTitle(NSLocalizedString("Hide optional fields", comment: ""), for: .normal)
        } else {
            optionalFieldsContainer.isHidden = true
            toggleOptionalFieldsButton.setTitle(NSLocalizedString("Show optional fields", comment: ""), for: .normal)
        }
    }
}
