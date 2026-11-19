# Sea Power: R.A.T.S. Radio English

The 43 English voices for [R.A.T.S. Radio](https://github.com/struckl/SeaPowerRadio), as an item of their own (voice pack `nato-en`).
American, Canadian, English, Scottish, Irish, Northern Irish, Australian and New Zealand accents, men and women.

- Needs R.A.T.S. Radio 2.0 or newer, and so a mod loader: [R.A.T.S. Keel](https://steamcommunity.com/sharedfiles/filedetails/?id=3835527459) or Anchor Chain, either one.
- Not released yet: no Workshop item.
- Bugs, ideas, questions: [R.A.T.S. feedback board](https://hub.sewerlabs.dev/s/radio)
- Source: [github.com/struckl/SeaPowerRadioEnglish](https://github.com/struckl/SeaPowerRadioEnglish)

## What it does

- Since Radio 2.0, Radio carries no voices. This pack and later language and accent packs plug into it.
- The pack comes with its mood takes.
- Pack format: Radio's `docs/voice-packs.md` and `docs/rats-bus.md`.

## Install

- Install R.A.T.S. Radio 2.0 or newer, then this pack, and switch both on in the game's Mod Manager.

## Settings

- None of its own. Voices are chosen in Radio's options.

## Compatibility

- `_info.ini` declares game 0.8.7 up to (not including) 0.10.0.
- Not run in the game yet.
- The pack is data only, no DLL.

## Feedback

- [R.A.T.S. feedback board](https://hub.sewerlabs.dev/s/radio)

## Building

- This repo holds only the item's page and packaging. The pack's files are in Radio's repo (`mod/voices/`); the rendered clips are not in git.
- Needs the Radio repo next to this one (`..\SeaPowerRadio`, with the 2.0 metadata).
- `powershell -File tools\package.ps1 [-RadioDir <Radio checkout>] [-VoicesDir <clips>] [-Install]` stages `dist\SeaPowerRadioEnglish\`.
- `-Install` puts the pack into `StreamingAssets\SeaPowerRadioEnglish` (game closed).

## Licenses and credits

- [R.A.T.S. Source License](LICENSE): read it, fork it, send fixes; no re-uploads, no reuse in other projects.
- Voices rendered with Chatterbox by Resemble AI (MIT license).
- Each voice is based on one speaker of the CSTR VCTK Corpus, University of Edinburgh (CC BY 4.0).
- Full credits: [LICENSE-VOICES.md](LICENSE-VOICES.md).

*R.A.T.S. - Ratte's Assorted Tactical Systems*
