# Vince Patrick Alferez — Portfolio

Personal portfolio of **Vince Patrick Alferez**, Flutter Developer. Single-page Flutter web app, deployed to Cloudflare Pages.

🌐 **Live:** [vincepatrickalferez.pages.dev](https://vincepatrickalferez.pages.dev/)

---

## About

A results-driven Flutter Developer with 5+ years of cross-platform mobile and web experience — Bloc/Cubit architecture, real-time communication, Firebase, and RESTful API design. The site itself is a Flutter port of a Claude Design handoff, written as a hand-laid scrollable layout (no router, no CMS) so every section can lean into bespoke painting, custom clippers, and the kind of typographic detailing that templated builders flatten.

## Stack

- **Framework:** Flutter 3.6+ / Dart
- **State:** `flutter_bloc` (Cubit) — scaffolded for future interactive sections
- **Typography:** `google_fonts` — Poppins (UI / display) + Lato (body)
- **Assets:** `flutter_svg` for vector glyphs, PNG sprites for brand marks
- **Links:** `url_launcher` for mailto + external project links
- **Hosting:** Cloudflare Pages (`flutter build web` → `build/web`)

## Layout

The page is a single `SingleChildScrollView` with `GlobalKey`-anchored sections and a fixed 44 px top bar that smooth-scrolls to each anchor:

| Section | What it does |
| --- | --- |
| **Hero** | Gray background with a diagonally-clipped black panel (custom `ClipPath`), portrait, intro line, role, and social icons. |
| **Professional Summary** | Black band with a hollow-stroke "PS" watermark behind the body copy. |
| **About me** | Radial gradient, boxed title, lead paragraph, "EXPLORE" CTA, and three service cards: Design · Development · Maintenance. |
| **Skills** | Seven grouped tile grids: Mobile Dev · Web Dev · Backend · Databases · Cloud & Services · Tools · Soft Skills. |
| **Portfolio** | Dark gallery, three filter tabs (All · Mobile Applications · Web Applications), two-column grid that stacks on mobile. |
| **Contact** | Custom ⎍-bordered form fields; submit composes a `mailto:` with subject + body. |
| **Footer** | Back-to-top, social row, copyright. |

Each portfolio card has its own custom canvas — pulse rings, scan lines, brush strokes, gradients — rather than relying on a single shared template, so the gallery doesn't read as one card repeated seven times.

## Featured projects

**Mobile**
- **PlateitUp!** — Recipe Sharing Community ([GitHub Releases](https://github.com/vintrickal/plateitup/releases))
- **The Feast** — Official app ([App Store](https://apps.apple.com/ph/app/the-feast-official-app/id6444299441) · [Play Store](https://play.google.com/store/apps/details?id=com.thefeast.app))
- **BiondEOC** — Davao City Emergency Response ([App Store](https://apps.apple.com/ph/app/biondeoc/id6737169600) · [Play Store](https://play.google.com/store/apps/details?id=com.biond.biondEoc))
- **LanaoEOC** — Lanao del Sur Emergency Response ([App Store](https://apps.apple.com/ph/app/lanaoeoc/id6744570282) · [Play Store](https://play.google.com/store/apps/details?id=com.biond.lanaoeoc))

**Web**
- **PaddleQ** — Pickleball Session Manager ([paddleq.pages.dev](https://paddleq.pages.dev/))
- **BiondEOC Admin** — Emergency Command System ([biondsolutions.com](https://biondsolutions.com/#/login))
- **LanaoEOC Admin** — Emergency Command System ([lanao.biondsolutions.com](https://lanao.biondsolutions.com/#/dashboard))

## Project structure

```
lib/
├── main.dart                       # App root, scroll controller, section anchors
├── theme/
│   └── app_theme.dart              # Colors, fonts, breakpoints, viewport helpers
├── cubit/                          # Cubit scaffolding for future interactivity
└── widgets/
    ├── topbar.dart                 # Fixed 44px nav + "CONTACT ME" pill
    ├── hero_section.dart           # Diagonal black-panel hero (custom clipper)
    ├── intro_band.dart             # Professional summary + "PS" watermark
    ├── about_section.dart          # Lead + 3 service cards
    ├── skills_section.dart         # 7 grouped skill grids
    ├── portfolio_section.dart      # Filterable 2-col project gallery
    ├── contact_section.dart        # Mailto form with custom borders
    ├── footer_section.dart         # Back-to-top + social + copyright
    ├── common/
    │   └── section_box.dart        # Boxed section title + ornament divider
    └── portfolio_cards/            # One card widget per project (bespoke canvas)

assets/
├── portfolio/                      # Project screenshots
├── icons/                          # Tech/brand glyphs
└── photos/                         # Portrait
```

## Running locally

```bash
# Requires Flutter SDK ^3.6.0
flutter pub get
flutter run -d chrome
```

## Building for production

```bash
flutter build web --release
# Output: build/web/  → deploy to Cloudflare Pages (or any static host)
```

## Responsiveness

Breakpoints live in `theme/app_theme.dart` (`kMobileBreak`, `kSmallBreak`). The hero, intro band, skills grids, portfolio columns, and topbar each branch their own desktop and mobile layouts rather than relying on a global responsive wrapper — keeps each section visually deliberate at its breakpoint.

## Contact

- **Email:** vincepatrickalferez@gmail.com
- **GitHub:** [vintrickal](https://github.com/vintrickal)
- **LinkedIn:** [vince-patrick-alferez](https://www.linkedin.com/in/vince-patrick-alferez-80095b167/)

---

© 2026 Vince Patrick Alferez. All rights reserved.
