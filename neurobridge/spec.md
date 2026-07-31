# NeuroBridge — Flutter UI build spec

> Paste this whole file into Claude Code as the opening prompt, or save it as `SPEC.md` in the repo root and tell Claude Code: *"Read SPEC.md and build phase 1."*

---

## Role and objective

You are building the complete front-end of **NeuroBridge**, a Flutter companion app for parents and therapists of nonverbal autistic children. It is a UX competition entry (PMN TIK — Desain Pengalaman Pengguna, Institut Teknologi Sepuluh Nopember).

**This build is presentation-layer only.** No API calls, no database, no auth backend. Every screen must be fully navigable and feel finished, running entirely on seeded in-memory data. The person judging this will tap through a running app — smoothness and polish are the deliverable, not correctness of business logic.

Flutter is already set up. Do not re-run `flutter create`.

---

## Non-negotiable constraints

1. **No backend.** All data comes from in-memory repositories seeded with realistic Indonesian fixture data. Wrap every repository behind an abstract interface so a real implementation can be dropped in later without touching a single widget.
2. **No dead ends.** Every button, tab, card, and list row navigates somewhere real. If a feature is out of scope, it still gets a screen with a designed empty state — never a `TODO` toast, never a `SnackBar('Coming soon')`.
3. **Copy is Indonesian**, sentence case, informal-but-respectful register (`kamu`, not `Anda`). Dates and times format with `intl` under the `id_ID` locale.
4. **Emoji, not illustrations.** Every emotion is represented by a system emoji on a tinted tile. No custom character art, no SVG mascots, no image assets for emotions.
5. **Emotion is never encoded by color alone.** Color + emoji + text label, always, together. This is an accessibility hard requirement.
6. Target **Android and iOS phone form factors**. Everything must survive a 360×640 screen and a 1.3× text scale factor without overflow.

---

## Design direction

The previous iteration was designed for the child: rainbow palette, cartoon mascots, playful rounded everything. That was the wrong user. The child interacts with this app for a few seconds at a time; the parent and therapist live in it daily, often while exhausted or stressed. **The chrome is now an adult tool. The child's emotional data is the only thing allowed to be colorful.**

### Color tokens

Define these in `core/theme/app_colors.dart` as a `ThemeExtension`. Do not invent additional colors.

**Chrome** — recedes, carries no meaning:

| Token | Hex | Use |
|---|---|---|
| `canvas` | `#F7F5FC` | Scaffold background (violet-tinted white, never gray, never cream) |
| `paper` | `#FFFFFF` | Card and sheet surfaces |
| `irisWash` | `#EFEBFC` | Selected chips, avatar backgrounds, tinted rows |
| `iris` | `#5B3FBF` | Primary — buttons, active nav, FAB, focus rings |
| `irisDeep` | `#3B2782` | Pressed states, headings on light surfaces |
| `ink` | `#191627` | Primary text |
| `slate` | `#6B6683` | Secondary text, labels, metadata |
| `hairline` | `#E6E2F2` | Borders, dividers |

**Emotion** — each emotion gets a solid accent plus a wash for tile backgrounds:

| Emotion | Emoji | Accent | Wash |
|---|---|---|---|
| Senang | 😊 | `#E8A33D` | `#FDF3E3` |
| Tenang | 😌 | `#3E9E8F` | `#E8F4F1` |
| Sedih | 😢 | `#4A7FC1` | `#EAF1F9` |
| Cemas | 😰 | `#9B5F9E` | `#F6ECF6` |
| Marah | 😠 | `#C9524B` | `#FBECEB` |
| Lelah | 😴 | `#7A8598` | `#F0F2F5` |

Model this as an `enum EmotionKind` carrying `label`, `emoji`, `accent`, and `wash` so a card, a chart bar, a journal row, and a ribbon capsule all read from one source.

Purple never appears as an emotion color, and emotion colors never appear in navigation or chrome. That separation is what makes the data legible.

### Typography

Bundle **Plus Jakarta Sans** locally in `assets/fonts/` and declare it in `pubspec.yaml`. Do not fetch fonts at runtime via `google_fonts` — it causes a visible font swap on first launch.

| Role | Size / weight / spacing |
|---|---|
| Display (screen titles) | 28 / w700 / -0.5 |
| Title (section headers) | 20 / w600 / -0.2 |
| Subtitle (card headers) | 16 / w600 / 0 |
| Body | 15 / w400 / 0, line-height 1.5 |
| Label (chips, buttons) | 14 / w500 / 0.1 |
| Caption (timestamps, axes) | 13 / w400 / 0.2 |

Timestamps and numeric columns must use `FontFeature.tabularFigures()` so digits don't jitter as values change.

### Space, shape, elevation

- 4pt spacing scale: 4, 8, 12, 16, 20, 24, 32, 48. Screen edge padding is 20. Vertical rhythm between sections is 24.
- Radii: 12 for cards, 16 for sheets and modals, 20 for emotion tiles, `StadiumBorder` for chips and pills.
- **No Material drop shadows.** Cards are `paper` fill plus a 1px `hairline` border. The only exception is the FAB, which gets a single soft shadow so it reads as floating above the content.

---

## Architecture

```
lib/
  main.dart
  core/
    theme/        app_colors.dart, app_typography.dart, app_theme.dart, app_spacing.dart
    router/       app_router.dart, routes.dart
    widgets/      nb_card, nb_button, nb_chip, nb_app_bar, nb_empty_state,
                  nb_emotion_tile, nb_section_header, nb_bottom_sheet
    utils/        date_format.dart, haptics.dart
  features/
    onboarding/   presentation/
    auth/         presentation/
    home/         presentation/ widgets/
    emotion_cards/ data/ domain/ presentation/ widgets/
    journal/      data/ domain/ presentation/ widgets/
    calm_mode/    data/ domain/ presentation/ widgets/
    progress/     data/ domain/ presentation/ widgets/
    child_profile/ data/ domain/ presentation/
    settings/     presentation/
  data/
    fixtures/     seed_data.dart
```

Each feature folder holds `domain/` (freezed models + abstract repository), `data/` (in-memory implementation + Riverpod provider), `presentation/` (screens), `widgets/` (feature-local widgets).

**Packages** — add with `flutter pub add` so versions resolve to current, do not hand-write version constraints:

```
flutter pub add flutter_riverpod go_router freezed_annotation json_annotation \
  intl fl_chart flutter_animate shared_preferences uuid collection
flutter pub add --dev build_runner freezed json_serializable very_good_analysis
```

---

## Navigation

`go_router` with `StatefulShellRoute.indexedStack` so each tab keeps its own scroll position and navigation stack.

**Four tabs:** Beranda · Kartu Emosi · Jurnal · Perkembangan

**Mode Tenang is not a tab.** It is a center-docked `FloatingActionButton` in `iris`, present on every tab, labeled with a leaf or wave icon. Rationale: it is the feature a parent opens mid-meltdown, one-handed, under stress — it must be reachable in one tap from anywhere. Use `FloatingActionButtonLocation.centerDocked` with a `BottomAppBar` notch, two tabs either side.

Routes: `/onboarding`, `/login`, `/register`, `/setup-child`, `/home`, `/cards`, `/cards/:id`, `/journal`, `/journal/new`, `/journal/:id`, `/calm`, `/calm/:activityId`, `/progress`, `/profile`, `/profile/switch`, `/settings`, `/settings/invite`.

---

## Screens

### 1. Onboarding — 3 pages
Full-bleed `canvas`, one large emoji per page, display-size headline, one body paragraph, page-dot indicator, "Lanjut" / "Mulai". Skip in the top right.

Copy:
1. 🧩 "Pahami yang belum bisa dikatakan" — Kartu emosi bergambar membantu anak menyampaikan perasaannya tanpa kata-kata.
2. 📔 "Catat, jangan mengingat-ingat" — Jurnal harian menyimpan pemicu dan respons anak, jadi kamu tidak perlu menghafalnya.
3. 🤝 "Satu cerita, semua pendamping" — Orang tua, guru, dan terapis melihat perkembangan yang sama.

### 2. Auth — login and register
Login: email, password, "Masuk", "Belum punya akun? Daftar". Register: name, email, password, then a role selector — two large selectable cards, **Orang tua** and **Terapis**. Any credentials succeed; navigate straight to `/setup-child` (parent) or `/home` (therapist). Show real inline validation on empty and malformed fields so it feels responsive.

### 3. Setup child profile
Name, age, optional photo (emoji avatar picker — a grid of face emoji, no image upload), diagnosis note, therapy schedule. Two steps with a slim progress bar.

### 4. Beranda (home)
Scrolling `CustomScrollView`:

- **Header** — child avatar chip (tap → profile switcher bottom sheet), greeting keyed to the device clock: "Selamat pagi, Bu Rina", notification bell with unread dot.
- **Week ribbon — the signature element.** A 7-column grid, one per day (Sen–Min). Each logged emotion that day appears as a small rounded capsule in its accent color, stacked vertically within the column, in chronological order. Today's column has a subtle `irisWash` background. Tapping a capsule opens that journal entry. On first load, capsules animate in with a 30ms stagger, scaling from 0.8 with `Curves.easeOutCubic`. This single component should let a parent read the shape of the week without reading a word.
- **Quick actions** — two wide buttons: "Catat emosi" and "Tulis jurnal".
- **"Neuro berkata…"** — an insight card on `irisWash` with a rounded left accent bar in `iris`. Fixture copy, phrased as an observation and never as a diagnosis: *"Marah paling sering muncul sekitar pukul 16.00 dalam 7 hari terakhir. Mungkin terkait transisi pulang sekolah."*
- **Riwayat terkini** — last 5 journal entries as rows: emotion emoji in a wash-tinted circle, label, time, one-line description. "Lihat semua" → Jurnal tab.
- **Quality time reminder** — a dismissible card suggesting a 15-minute activity, with "Tandai selesai".

### 5. Kartu Emosi
Search field, horizontal filter chips (Semua · Senang · Sedih · Marah · Cemas · Tenang · Lelah), then a 2-column grid of emotion tiles.

Each tile: 20-radius, wash background, large emoji centered (48sp), label below in the accent color at w600. Pressing scales to 0.96 over 100ms with light haptic feedback.

Tap → `Hero`-animated bottom sheet: large emoji, emotion name, "Apa yang sedang terjadi?" context chips (Di rumah · Di sekolah · Terapi · Makan · Tidur · Bermain), optional note field, "Simpan ke jurnal". Saving pops the sheet, shows a confirmation `SnackBar`, and the new entry animates into the home ribbon.

A "Tambah kartu" tile sits last in the grid: pick an emoji from a picker, name it, choose an accent from the six-color palette.

### 6. Jurnal Harian
Segmented filter (Hari ini · Minggu ini · Bulan ini) plus a search field. Entries group under sticky month/day headers.

Row layout: left rail showing day number stacked over weekday abbreviation, then emotion pill (emoji + label on wash), timestamp right-aligned in tabular figures, description on the second line, and a small avatar chip showing who logged it — parent, teacher, or therapist. That last detail is the whole collaborative point of the product; make it visible.

FAB inside the tab (distinct from the global Mode Tenang FAB — use an extended FAB labeled "Entri baru") opens a full-screen form: emotion picker row, time picker, activity/context chips, description, trigger field, "yang sudah dicoba" field, effectiveness rating (three faces), optional photo placeholder.

Tapping a row opens a read view with an edit action.

### 7. Mode Tenang
Opens fast and calm. Reduce visual density here deliberately — this screen is used under stress.

- Header: "Mode tenang", subtitle "Pilih yang paling cocok saat ini".
- Activity list: Pernapasan 4-7-8 · Tekanan dalam (deep pressure) · Musik lembut · Hitung mundur visual · Ruang gelap. Each is a wide row: icon in an `irisWash` circle, name, duration, one-line description.
- Tap → player screen. For breathing, draw a `CustomPainter` circle that expands and contracts on the 4-7-8 cycle with a synchronized text cue ("Tarik napas… Tahan… Hembuskan"), a ring progress indicator, and a large "Selesai" button. Keep the screen awake during the exercise.
- On finish: "Bagaimana hasilnya?" — three faces (membantu / sedikit membantu / belum membanto), then return to the previous screen. Record the rating in the in-memory repo so the Progress screen can show "aktivitas paling efektif".

### 8. Perkembangan (dashboard)
`fl_chart`, all charts in emotion accent colors, all axes and gridlines in `hairline`.

- Range selector: 7 hari · 30 hari · 3 bulan.
- **Frekuensi emosi** — horizontal bar chart, one bar per emotion in its accent, emoji as the axis label.
- **Tren meltdown** — line chart, weekly count.
- **Pemicu teratas** — ranked list with proportional bars.
- **Aktivitas paling efektif** — ranked list from Mode Tenang ratings.
- **Konsistensi jurnal** — a 30-cell contribution-style grid, `irisWash` for empty and `iris` for filled.

Each card gets a one-sentence plain-language reading beneath the chart. Every one of them is framed as an observation, never a clinical conclusion.

### 9. Profile, switcher, settings, invite
Profile switcher is a bottom sheet listing children with "Tambah profil baru". Settings covers notifications, language, privacy, about. The invite screen shows connected caregivers with role badges and an "Undang pendamping" button that opens a share sheet with a fake code — designed and complete, backed by nothing.

---

## Motion

Motion here should feel *settled*, not springy. This is a care tool, not a game.

- Duration 200–320ms. Curves: `Curves.easeOutCubic` for entrances, `easeInOutCubic` for transitions. **No bounce, no elastic, no overshoot.**
- Tab switching: fade-through (fade out 90ms → fade in 210ms with a 4px upward slide).
- Push navigation: shared-axis horizontal.
- List entrances: staggered `fadeIn` + `slideY(begin: 0.08)` at 40ms intervals, capped at 8 items. **First build only** — never replay on rebuild. Guard this with a flag or `flutter_animate`'s `.animate(onPlay:)` used carefully.
- Emotion tile → detail sheet: `Hero` on the emoji.
- Saving an entry: light haptic + `SnackBar` + the new row animating into the list.
- Charts animate from zero on first paint only.
- **Respect reduced motion.** Check `MediaQuery.of(context).disableAnimations` and drop all decorative animation to instant when true.

---

## Accessibility (treat as acceptance criteria, not polish)

- Emotion = color + emoji + label, always all three.
- Every emoji-only element carries a `Semantics(label: …)`. A screen reader announcing "grinning face" instead of "Senang" is a bug.
- Minimum 48×48 touch targets.
- Body text meets 4.5:1 against its background; verify `slate` on `canvas` and every accent on its own wash.
- The layout must survive `textScaleFactor: 1.3` with no overflow. Test it.
- Visible focus indicators for keyboard and switch-control navigation.

---

## Fixture data

`data/fixtures/seed_data.dart` should hold roughly 30 days of realistic history for two children:

- **Arka**, 6, nonverbal, therapy twice weekly — dense data. Emotions should cluster believably: more `Marah` in late afternoon, more `Tenang` after therapy sessions, a `Sedih` cluster during one bad week. The Neuro insight card must be *true* against this data. Judges will check.
- **Kirana**, 4, sparse data — this is what a new user's app looks like, and it's the state that exposes bad empty states.

Entries must be authored by a mix of `orangTua`, `guru`, and `terapis` so the collaborative UI has something to show.

---

## Empty states

Design each one properly: relevant emoji, a plain-language line about what belongs here, and one primary action button. Never a bare "No data".

- Jurnal empty: "Belum ada catatan hari ini." + "Tulis entri pertama"
- Search no results: "Tidak ada yang cocok dengan '…'" + "Hapus filter"
- Progress with insufficient data: "Butuh sekitar 7 hari catatan untuk melihat pola." + "Catat emosi sekarang"

---

## Build order

Work in phases. **Run `flutter analyze` after every phase and fix everything before moving on.** Show me a running app at the end of each phase.

1. **Foundation** — theme extension, color and type tokens, spacing constants, `core/widgets` primitives (`NbCard`, `NbButton`, `NbChip`, `NbEmotionTile`, `NbEmptyState`, `NbSectionHeader`), bundled fonts. Build a scratch `/dev/tokens` gallery route showing every primitive in every state so we can review the system before any screen exists.
2. **Shell** — go_router, `StatefulShellRoute`, bottom bar with notched center FAB, four placeholder tabs. Verify state preservation across tab switches.
3. **Models and fixtures** — freezed models, abstract repositories, in-memory implementations, Riverpod providers, seed data.
4. **Beranda** — including the week ribbon. This screen sets the quality bar for everything after it; do not move on until it feels right.
5. **Kartu Emosi** — grid, filters, Hero detail sheet, save flow.
6. **Jurnal** — grouped list, filters, entry form, detail view.
7. **Mode Tenang** — list plus the breathing player.
8. **Perkembangan** — all five charts.
9. **Onboarding, auth, profile, settings** — the surrounding flows.
10. **Motion and accessibility pass** — apply the full motion spec, audit contrast, test at 1.3× text scale, verify reduced motion, add every missing `Semantics` label.

---

## Definition of done

- `flutter analyze` is clean under `very_good_analysis`.
- Every route is reachable by tapping, starting from a cold launch.
- Screenshots at 360×640 and 430×932 show no overflow, at both 1.0× and 1.3× text scale.
- No hardcoded `Color(0x…)` anywhere outside `app_colors.dart`. No hardcoded `TextStyle` outside `app_typography.dart`. No magic spacing numbers outside `app_spacing.dart`.
- No `print` statements, no commented-out code, no unused imports.
- Swapping one in-memory repository for a real one would require editing exactly one provider file.
