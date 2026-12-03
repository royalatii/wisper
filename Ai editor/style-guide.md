# Style guide: Urdu explainer shorts

Learned from four reference videos (stored locally in `input/reference/`, not committed):

| Ref | Channel | Topic | Length | Cuts |
| --- | --- | --- | --- | --- |
| ref1 | Startup Pakistan | Schools charging summer-vacation fees | 50.8 s | 21 (one every ~2.4 s) |
| ref2 | Talha Reviews | Tim Hortons app sending data to Israel | 78.7 s | 35 (~2.2 s) |
| ref3 | Talha Reviews | E-challan traffic fines in Lahore | 68.8 s | 38 (~1.8 s) |
| ref4 | Talha Reviews | WhatsApp sound stickers | 48.6 s | 19 (~2.6 s) |

All four end with about 4 seconds of TikTok's own logo outro. TikTok adds that when a video is
downloaded; it is **not** part of the edit and should not be copied.

The "house style" below is mostly Talha Reviews (three of four references). Startup Pakistan
notes are marked **(SP)**.

## 1. Format

- Vertical 9:16. Deliver at **1080×1920, 30 fps**, H.264, AAC 44.1/48 kHz stereo.
  (The references are 576×1024 only because they were downloaded from TikTok.)
- **45–80 seconds** long.
- Keep the bottom-right corner and the bottom ~12% clear: TikTok puts its watermark,
  username, caption text and buttons there.

## 2. Structure

1. **Hook, 0–3 s.** The first frame is already a designed title card, never a plain shot:
   - Big headline in two tiers: a small wide-tracked white kicker line ("TIM HORTONS APP")
     over a huge condensed red line ("DATA ISRAEL KO").
   - Behind it: the presenter cut out or framed tight, with topic imagery around them
     (logos, flags, a dotted world map with a red arc connecting places, the product).
   - Or a full-bleed phone/app visual with the presenter in a circle, or the presenter in
     the bottom half with the topic visual above.
2. **Body.** The presenter talks to camera, and the picture changes every **2–3 seconds**:
   jump cut with a punch-in, a cutaway, a graphic, a layout change. No talking-head stretch
   runs longer than ~6–8 s without something new appearing on screen.
3. **Proof beats.** Each claim gets a visual receipt: news card, article screenshot,
   official quote card, website screen recording, app UI recreation.
4. **Call to action, last ~6 s.** A profile pill pops in over the presenter (avatar, channel
   name, verified tick, "Follow" button), a cursor taps it and it flips to "Following ✓",
   while the presenter says some version of "follow karo".
5. **Logo sting, ~2 s.** The channel monogram ("TR") in a glitchy RGB-split, chrome
   treatment, ending on a lens-flare white-out. **(SP)** has no sting.

## 3. Layouts

Rotate between these; consecutive shots should rarely share a layout.

| Layout | Description |
| --- | --- |
| **Full talking head** | Presenter centred, medium shot. Alternate **wide ↔ tight (≈115–125% punch-in)** at every jump cut. |
| **Split screen** | Graphic or screen recording in the top ~45–50%, presenter in the bottom half. The seam is a soft wavy/curved edge, and the caption pill sits on the seam. |
| **Graphic + presenter bubble** | Full-screen graphic or phone mockup, presenter in a **circle (~25% of width) with a thin red ring**, lower right, above the safe zone. |
| **Full-bleed cutaway** | Photoreal B-roll image or clip (often AI-generated: police, offices, street scenes, the product) with a slow push-in. |
| **(SP) Box over host** | Presenter in a rounded vertical box over an illustration at the bottom, or in a circle above a stamped label ("COMPLAINT"). |

## 4. Captions

Captions are on almost every second of speech, in **Roman Urdu** (Urdu written in Latin
letters), with English words kept as English. Two styles:

**Style A: karaoke pill** (ref2, ref3)
- White fully rounded pill, slight shadow, centred horizontally at ~55–60% of frame height
  (on the split-screen seam when there is one).
- Bold geometric sans (Poppins/Montserrat SemiBold–Bold), about 40 px at 1080 px wide.
  The pill is ~45–55% of the frame width.
- 2–4 words at a time. Words already spoken are **dark maroon (#7A0F1F)**; words still to
  come are **light grey (#B9B9B9)**, so the highlight sweeps across the pill as he speaks.

**Style B: big two-tone chest caption** (ref4)
- Two short lines, all caps, centred on the presenter's chest (~60% height).
- Line 1: smaller, white at ~70% opacity, condensed sans.
- Line 2: larger, **orange-red (#FF4A1C → #E8321A)**, heavy condensed italic-ish sans
  (Anton / Bebas Neue / Oswald Bold), with a soft glow.
- Sometimes placed **behind** the presenter (person cut-out over the text).
- Words appear in phrase-sized chunks that change with the speech.

**(SP)**: no burned-in spoken captions; instead a quoted sentence types out in an outlined
orange rounded box at the top of the frame.

## 5. Typography

| Role | Look | Free equivalents |
| --- | --- | --- |
| Hook headline | Ultra-condensed heavy sans, red with dark gradient | Anton, Bebas Neue, Oswald 700 |
| Kicker / label | Wide extended geometric sans, small, tracked out | Archivo Expanded, Syncopate, Unbounded |
| Editorial title | High-contrast serif, maroon or cream | DM Serif Display, Playfair Display |
| Elegant accent | Thin light serif, often with a glow ("most of the peopple", "Current Conditions") | Cormorant Garamond Light |
| UI / body | Clean sans | Inter, SF Pro look-alike, Poppins |

A common pairing: **serif italic accent word + bold sans** ("WhatsApp *Sound* Stickers", the
accent word in red).

## 6. Colour

**Talha Reviews palette**
- Deep maroon/black-cherry backgrounds: `#1A0507` → `#4A0B12` radial gradients with a red glow.
- Brand crimson: `#C8102E` / `#B3122B`.
- Cream paper: `#F6EFE6` / `#EFE6DA` for editorial and quote cards.
- White text, grey (`#B9B9B9`) for inactive caption words.
- Footage is warm and slightly golden (practical lamps, plants, bookshelves), with
  lifted shadows and creamy skin tones.

**(SP) palette**: mint/teal green gradient backgrounds, orange (`#F7A11A`) outlines and
accents, white.

## 7. Motion graphics library

Recreate these in HyperFrames (`motion/`); most map onto registry blocks or simple GSAP.

- **Phone mockup** (modern iPhone, thin bezel, dynamic island) showing a recreated app screen.
  Scales up from ~70% with overshoot, then the screen inside scrolls or animates.
- **App UI recreations**: permission dialogs ("Allow Tracking?" with Accept / Not now), list
  rows that tick in one by one with red "SENT" tags, settings toggles flipping, a map with a
  location pin and pulsing Wi-Fi icons, a lock screen with a moving red tracking line,
  calendar with a circled date, a banking app with fines.
- **Dotted world map** in dark red, country labels in wide caps, a glowing red arc and
  dots travelling between two places.
- **News card**: red "NEWS" pill tag, thin rule, location and date, huge serif headline on a
  maroon block with a gold second line, a gold subtitle pill, body text that blurs out
  toward the bottom.
- **Quote card**: cream background, wide-caps label ("TIM HORTONS KA KEHNA"), big red quote
  mark, the quote typing in, a red pill underneath ("Hum data nahi bechte").
- **Big number/word slam**: "2022", "UNIT 8200", "IGNORE" in giant condensed red or chrome
  text over a dark background, with silhouettes or a phone underneath.
- **Article/screenshot**: real article or website screenshot in a white card, key sentence
  highlighted in red.
- **Follow pill** (see Structure) and **logo sting**.

## 8. Transitions

Short and punchy; nothing longer than ~6 frames (0.2 s).

- **Colour-flash whip**: 4–6 frames of heavy directional motion blur with a colour shift
  (warm orange flash, then cool teal), landing on the next shot.
- **Light leak**: pink/orange light leak washing over the presenter for 3–5 frames,
  usually into a split-screen or cutaway.
- **Scale pop**: the new element (phone, card) grows from ~70–80% with a small overshoot.
- **Push up**: UI content slides up out of frame as the next screen slides in.
- **Hard cuts** for everything else, including every jump cut in the talking head.

## 9. Pace rules of thumb

- A visual change every **~2–2.5 s** on average (median shot about 2 s, never more than ~8 s).
- Cut all breaths, ums and pauses: the audio never drops to silence between sentences.
- Bring a graphic in **on the word** that names it.
