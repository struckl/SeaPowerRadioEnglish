# Sea Power: R.A.T.S. Radio - English Male Pack

The 30 male English voices for [R.A.T.S. Radio Net](https://github.com/struckl/SeaPowerRadio), as an item of their own (voice pack `nato-en`, male part).

| | |
| --- | --- |
| Questions | [R.A.T.S. Discord](https://discord.gg/CzuHd4f8Yf): help, ideas, talk; the first place to ask |
| Version | `1.0.0` (2026-12-27) |
| Game | Sea Power 0.9.3 (build 261116), the current main version |
| Needs | [R.A.T.S. Radio Net](https://steamcommunity.com/sharedfiles/filedetails/?id=3826433579), and so [Keel](https://steamcommunity.com/sharedfiles/filedetails/?id=3835527459), the mod loader, 0.10.0 or newer |
| Get it | Steam Workshop, or the main menu message of Radio Net (about 300 MB) |
| Settings | none of its own; voices are chosen in Radio Net's options |
| Bug reports | [R.A.T.S. Discord](https://discord.gg/CzuHd4f8Yf) |
| Source | R.A.T.S. Source License, see `LICENSE` |

## Features

- 30 male voices: American, Canadian, English, Scottish, Irish, Northern Irish and Australian accents.
- Works alone or together with the Female Pack: folders with the same pack Id are one pack.
- Data only, no DLL. Pack format: Radio's `docs/voice-packs.md` and `docs/rats-bus.md`.

## Install

1. Install R.A.T.S. Radio Net.
2. Install this pack and switch it on in the Mods menu. It speaks from the next mission on; switched off there, it stays silent.

## Building

- This repo holds only the item's page and packaging. The pack's files are in Radio Net's repo (`SeaPowerRadio`, `mod/voices/`); the rendered clips are not in git.
- Needs the Radio Net repo next to this one (`..\SeaPowerRadio`).

```powershell
powershell -File tools\package.ps1 [-RadioDir <Radio checkout>] [-VoicesDir <clips>] [-Install]
```

It stages `dist\SeaPowerRadioEnglish\`; `-Install` puts the pack into `StreamingAssets\SeaPowerRadioEnglish` (game closed).

## Credits and license

- [R.A.T.S. Source License](LICENSE): read it, fork it, send fixes; no re-uploads, no reuse in other projects.
- Voices rendered with [Chatterbox](https://github.com/resemble-ai/chatterbox) (MIT license).
- Each voice is based on one speaker of the CSTR VCTK Corpus, University of Edinburgh (CC BY 4.0).
- Full credits: [LICENSE-VOICES.md](LICENSE-VOICES.md).

*R.A.T.S. - Ratte's Assorted Tactical Systems*
