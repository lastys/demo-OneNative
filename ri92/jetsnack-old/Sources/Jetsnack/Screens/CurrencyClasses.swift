import Foundation

// from global.formatPrice
func formatPrice(_ price: Int64) -> String {
    return NumberFormat.getCurrencyInstance().format(
            BigDecimal(price).movePointLeft(2),
        )
}

