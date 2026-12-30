# UoMosulTheme2.0 (OJS 3.5+)

A modern, Q1-inspired academic journal theme for **Open Journal Systems (OJS) 3.5+**, designed with editorial serif typography, structured article layouts, journal metrics banners, and full Arabic/RTL support.

## Highlights

- **OJS 3.5+ Native Architecture**: Uses PHP 8.2+ namespaces (`APP\plugins\themes\uoMosulTheme`), extends `PKP\plugins\ThemePlugin`, and inherits `defaultthemeplugin` for seamless core compatibility.
- **Q1 Editorial Color Palettes**: Switch directly in OJS Appearance settings between:
  - *Oxford Navy* (Deep Navy & Academic Gold)
  - *Nature Crimson* (Burgundy & Warm Brass)
  - *Lancet Teal* (Clinical Teal & Gold)
  - *Cambridge Emerald* (Forest Green & Brass)
- **Curated Academic Typography**: Choose between *Editorial Serif + Clean Sans* (`Newsreader` + `Source Sans 3`), *Classic Academic* (`Playfair Display` + `Lora`), or *Modern Scientific* (`Merriweather` + `Inter`), paired with `IBM Plex Mono` for DOIs and ISSNs.
- **Journal Prestige & Metrics Strip**: Configurable Impact Factor, CiteScore, Quartile/Indexing badge, Online/Print ISSN, and Open Access indicators.
- **Two-Column Article Landing Page**: Sticky action sidebar (PDF/HTML galleys, publication date, issue link, How to Cite), reading progress bar, and one-click DOI copy button.
- **First-Class RTL Support**: Automatic `dir="rtl"` handling and `styles/rtl.less` for Arabic and other RTL locales, with `en` and `ar` `.po` translations included.

## Installation (OJS 3.5+)

1. Copy this directory into your OJS installation's `plugins/themes/` folder as `uoMosulTheme` (OJS 3.5 does not allow dots `.` in plugin directory names):
   ```bash
   cp -r UoMosulTheme2.0 /path/to/ojs/plugins/themes/uoMosulTheme
   ```
2. Log in to OJS as a Journal Manager or Site Administrator.
3. Go to **Settings → Website → Plugins → Installed Plugins** and enable **UoMosulTheme2.0**.
4. Go to **Settings → Website → Appearance → Theme**, select **UoMosulTheme2.0**, and configure your color palette, typography, Impact Factor, CiteScore, and Open Access badge.
5. Clear template and CSS caches (**Administration → Clear Data Caches / Clear Template Cache**).

## Quick Visual Preview

Open `preview.html` in any web browser to preview the Q1 layout and interactively test all 4 academic color palettes without needing a running OJS server.

## License

Distributed under the GNU GPL v3.
