# Sea Power: R.A.T.S. Radio English

The 43 English voices for [R.A.T.S. Radio Net](https://github.com/struckl/SeaPowerRadio), as an item of their own (voice pack `nato-en`).

| | |
| --- | --- |
| Questions | [R.A.T.S. Discord](https://discord.gg/CzuHd4f8Yf): help, ideas, talk; the first place to ask |
| Version | unreleased (the first version gets its number on release day) |
| Game | declares Sea Power 0.8.7 up to (not including) 0.10.0; not run in the game yet |
| Needs | R.A.T.S. Radio Net (its Workshop item is decided with the release), and so [Keel](https://steamcommunity.com/sharedfiles/filedetails/?id=3835527459), the mod loader, with Keel Audio |
| Get it | not released yet, no Workshop item |
| Settings | none of its own; voices are chosen in Radio Net's options |
| Bug reports | [R.A.T.S. feedback board](https://hub.sewerlabs.dev/s/radio) |
| Source | R.A.T.S. Source License, see `LICENSE` |

## Features

- 43 voices: American, Canadian, English, Scottish, Irish, Northern Irish, Australian and New Zealand accents, men and women.
- The pack comes with its mood takes.
- Data only, no DLL. Pack format: Radio's `docs/voice-packs.md` and `docs/rats-bus.md`.

## Install

1. Install R.A.T.S. Radio Net.
2. Install this pack and switch both on in the game's Mod Manager.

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
