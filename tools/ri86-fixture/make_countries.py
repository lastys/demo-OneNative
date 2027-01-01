# Writes countries.json: a small stand-in for restcountries.com's v2 answers (the API now answers every v2 call with a deprecation error).
# Values are in the v2 shape the app decodes: name, translations, population, alpha2Code (the flag), alpha3Code, capital, currencies, borders.
import json
E = [{"code": "EUR", "name": "Euro", "symbol": "€"}]
rows = [
 # name, a2, a3, population, capital, currencies, borders, de, fr, ja
 ("Algeria", "DZ", "DZA", 43851043, "Algiers", [{"code": "DZD", "name": "Algerian dinar", "symbol": "د.ج"}], ["ESP"], "Algerien", "Algérie", "アルジェリア"),
 ("Austria", "AT", "AUT", 8917205, "Vienna", E, ["CZE", "DEU", "HUN", "ITA", "LIE", "SVK", "SVN", "CHE"], "Österreich", "Autriche", "オーストリア"),
 ("Belgium", "BE", "BEL", 11555997, "Brussels", E, ["FRA", "DEU", "LUX", "NLD"], "Belgien", "Belgique", "ベルギー"),
 ("Brazil", "BR", "BRA", 212559409, "Brasília", [{"code": "BRL", "name": "Brazilian real", "symbol": "R$"}], [], "Brasilien", "Brésil", "ブラジル"),
 ("Cambodia", "KH", "KHM", 16718971, "Phnom Penh", [{"code": "KHR", "name": "Cambodian riel", "symbol": "៛"}, {"code": "USD", "name": "United States dollar", "symbol": "$"}], ["LAO", "THA", "VNM"], "Kambodscha", "Cambodge", "カンボジア"),
 ("Canada", "CA", "CAN", 38005238, "Ottawa", [{"code": "CAD", "name": "Canadian dollar", "symbol": "$"}], ["USA"], "Kanada", "Canada", "カナダ"),
 ("Czech Republic", "CZ", "CZE", 10698896, "Prague", [{"code": "CZK", "name": "Czech koruna", "symbol": "Kč"}], ["AUT", "DEU", "POL", "SVK"], "Tschechische Republik", "République tchèque", "チェコ"),
 ("Denmark", "DK", "DNK", 5831404, "Copenhagen", [{"code": "DKK", "name": "Danish krone", "symbol": "kr"}], ["DEU"], "Dänemark", "Danemark", "デンマーク"),
 ("France", "FR", "FRA", 67391582, "Paris", E, ["AND", "BEL", "DEU", "ITA", "LUX", "MCO", "ESP", "CHE"], "Frankreich", "France", "フランス"),
 ("Germany", "DE", "DEU", 83240525, "Berlin", E, ["AUT", "BEL", "CZE", "DNK", "FRA", "LUX", "NLD", "POL", "CHE"], "Deutschland", "Allemagne", "ドイツ"),
 ("Italy", "IT", "ITA", 59554023, "Rome", E, ["AUT", "FRA", "SMR", "SVN", "CHE", "VAT"], "Italien", "Italie", "イタリア"),
 ("Japan", "JP", "JPN", 125836021, "Tokyo", [{"code": "JPY", "name": "Japanese yen", "symbol": "¥"}], [], "Japan", "Japon", "日本"),
 ("Luxembourg", "LU", "LUX", 632275, "Luxembourg", E, ["BEL", "FRA", "DEU"], "Luxemburg", "Luxembourg", "ルクセンブルク"),
 ("Netherlands", "NL", "NLD", 17441139, "Amsterdam", E, ["BEL", "DEU"], "Niederlande", "Pays-Bas", "オランダ"),
 ("Niger", "NE", "NER", 24206636, "Niamey", [{"code": "XOF", "name": "West African CFA franc", "symbol": "Fr"}], ["DZA", "NGA"], "Niger", "Niger", "ニジェール"),
 ("Nigeria", "NG", "NGA", 206139587, "Abuja", [{"code": "NGN", "name": "Nigerian naira", "symbol": "₦"}], ["NER"], "Nigeria", "Nigéria", "ナイジェリア"),
 ("Poland", "PL", "POL", 37950802, "Warsaw", [{"code": "PLN", "name": "Polish złoty", "symbol": "zł"}], ["CZE", "DEU"], "Polen", "Pologne", "ポーランド"),
 ("Spain", "ES", "ESP", 47351567, "Madrid", E, ["FRA", "DZA"], "Spanien", "Espagne", "スペイン"),
 ("Switzerland", "CH", "CHE", 8636896, "Bern", [{"code": "CHF", "name": "Swiss franc", "symbol": "Fr."}], ["AUT", "FRA", "ITA", "DEU"], "Schweiz", "Suisse", "スイス"),
 ("United States of America", "US", "USA", 329484123, "Washington, D.C.", [{"code": "USD", "name": "United States dollar", "symbol": "$"}], ["CAN"], "Vereinigte Staaten von Amerika", "États-Unis", "アメリカ合衆国"),
]
out = [{"name": n, "alpha2Code": a2, "alpha3Code": a3, "population": p, "capital": c, "currencies": cur, "borders": b,
        "translations": {"de": de, "fr": fr, "ja": ja}} for (n, a2, a3, p, c, cur, b, de, fr, ja) in rows]
json.dump(out, open("countries.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)
