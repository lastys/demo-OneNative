// ri-26: restcountries.com v2, the backend of the original countries app, is gone (every v2 and v3 call now answers
// "This API version has been deprecated", the v5 needs an API key). This writes the two fixtures that stand in for it, in v2's shape:
//   countries.json  the list of `/all?fields=name,translations,population,flag,alpha3Code` (plus alpha2Code, which the app's decoder reads for the flag)
//   details.json    `/name/<name>` by exact name: capital, currencies, borders
// Source: mledoze/countries (the dataset restcountries was built on) for names, translations, capitals, currencies and borders; the World Bank for the population (2022).
// Run: node tools/ri26-fixtures.js   (needs the network; the outputs are committed)
const fs = require('fs');
const https = require('https');
const get = url => new Promise((resolve, reject) => https.get(url, r => {
  if (r.statusCode >= 300 && r.statusCode < 400 && r.headers.location) return resolve(get(r.headers.location));
  let b = ''; r.on('data', d => b += d); r.on('end', () => resolve(JSON.parse(b)));
}).on('error', reject));

(async () => {
  const countries = await get('https://raw.githubusercontent.com/mledoze/countries/master/countries.json');
  const wb = await get('https://api.worldbank.org/v2/country/all/indicator/SP.POP.TOTL?format=json&date=2022&per_page=400');
  const population = {};
  for (const row of wb[1]) if (row.value != null) population[row.countryiso3code] = row.value;
  const v2 = { deu: 'de', spa: 'es', fra: 'fr', jpn: 'ja', ita: 'it', bre: 'br', por: 'pt', nld: 'nl', hrv: 'hr', per: 'fa' };
  const list = [], details = {};
  for (const c of countries.sort((a, b) => a.name.common.localeCompare(b.name.common))) {
    const translations = {};
    for (const [k, code] of Object.entries(v2)) if (c.translations && c.translations[k]) translations[code] = c.translations[k].common;
    list.push({ name: c.name.common, translations, population: population[c.cca3] ?? 0, alpha2Code: c.cca2, alpha3Code: c.cca3 });
    details[c.name.common] = {
      capital: (c.capital && c.capital[0]) || '',
      currencies: Object.entries(c.currencies || {}).map(([code, v]) => ({ code, name: v.name, symbol: v.symbol })),
      borders: c.borders || [],
    };
  }
  fs.mkdirSync('Sources/Ri26Countries/Fixtures', { recursive: true });
  fs.writeFileSync('Sources/Ri26Countries/Fixtures/countries.json', JSON.stringify(list));
  fs.writeFileSync('Sources/Ri26Countries/Fixtures/details.json', JSON.stringify(details));
  console.log(list.length + ' countries, ' + Object.keys(details).length + ' details');
})();
