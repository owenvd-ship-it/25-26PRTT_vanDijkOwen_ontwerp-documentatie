Plaats hier de header-afbeelding die in de `hero`-sectie van de site gebruikt wordt.

Bestandsnaam en locatie
- Sla de foto op als: `images/header.jpg`
- Pad relatief aan de projectroot: `images/header.jpg`

Aanbevolen grootte en formaat
- Gebruik een breedbeeldafmeting, bijv. 1920×800 of 1600×600 voor snelle laadtijden.
- Bewaar als JPEG voor compatibiliteit. Maak daarnaast een `.webp` versie voor snellere levering.

Snel optimaliseren (macOS)
- Verklein/resize met `sips`:

```bash
sips -Z 1600 "path/to/your/original.jpg" --out images/header.jpg
```

- Converteer naar WebP (als je `cwebp` hebt, via Homebrew `brew install webp`):

```bash
cwebp -q 80 images/header.jpg -o images/header.webp
```

Waarom deze stappen?
- De CSS verwijst naar `../images/header.jpg` vanuit `css/style.css`. Zorg dat het bestand precies `images/header.jpg` heet.
- Een naastliggende `webp`-versie maakt de site sneller in browsers die dat ondersteunen.

Als je wilt kan ik de door jou bijgevoegde afbeelding voor je optimaliseren en toevoegen — geef dan toestemming om het bestand in dit project te uploaden.

Automatisch script
- Er is nu een script `tools/optimize-header.sh` dat je lokaal kunt draaien om de foto naar:
	- `images/header.jpg` (gere-size) en
	- `images/header.webp` (optioneel, als `cwebp` aanwezig)
	te plaatsen.

Voorbeeld (macOS, Terminal):
```bash
# verplaats eerst je gedownloade afbeelding naar bijvoorbeeld Downloads
# en voer daarna vanaf de projectroot uit:
./tools/optimize-header.sh ~/Downloads/naam-van-afbeelding.jpg
```

Het script gebruikt `sips` (macOS) om te schalen naar max 1600px breed. Voor webp conversie is `cwebp` nodig (installeren via `brew install webp`).