# Solar Curtains

Volumetric auroras for KSP. They fold, ripple and flare up during storms, and you can fly through them.

This is a modified version of [Realistic Volumetric Aurorae](https://github.com/HereComesTheBoom69/KSP-Realistic-Volumetric-Aurorae) by HereComesTheBoom.

<!-- screenshots go here -->

## Requirements

- KSP 1.12.x, Windows
- [ModuleManager](https://github.com/sarbian/ModuleManager), if you use any of the planet or visual packs below. It removes their old flat auroras so you don't see both.

**Recommended**

- KSP Retooled. This is what I play and test on.
- EVE with Blackrack's volumetric clouds. Clouds will cover the aurora properly.

Tilt'Em is supported, so auroras follow the planet's tilt.

## Supported planets

| Pack | Planets |
| --- | --- |
| Stock | Kerbin, Duna, Eve, Jool, Laythe |
| Sol | Earth, Jupiter, Saturn, Uranus, Neptune |
| OPM | Sarnus, Urlum, Neidon, Tekto |
| JNSQ Reborn | Kerbin, Duna, Eve, Jool, Laythe, Lindor |
| Promised Worlds | Bis, Donk, Dorau, Gurdamma, Lapat, Ovin, Glumo, Merbel |
| Cosmic Serenity | Sobek, Erebus, Icarus, Poseidon, Caelus, Enmy, Folie, Iris, Zephyra, Hai, Hundun, Laozi, Lingbao, Qi, Shan, Yang |
| KSS2 | Glacian, Iores, Teshyr, Vespin, Grav, Alva, Blalo, Elno, Ilve, Kaith, Novin, Brumal, Cald, Fumar, Gloam, Rime, Tirmun, Hetoo, Vael, Hydron |

You don't need any of these packs. Configs for planets you don't have do nothing.

## Install

1. If you have Realistic Volumetric Aurorae, delete `GameData/RealisticVolumetricAurorae`.
2. Put the `SolarCurtains` folder in `GameData`.

## Settings

With Sol, the toolbar button turns the aurora on or off for each planet. With OPM, it picks between a realistic and a generic aurora for Urlum.

Everything else is in `SolarCurtains/Configs`, one file per planet. The ones you'll probably want:

- `brightness`: how bright it is
- `latCenter`: how close it sits to the poles (higher is closer)
- `altTopFraction`: how tall it is
- `baseAnimSpeed`, `stormAnimSpeed`: how fast it moves, normally and in storms
- `colorLow`, `colorMid`, `colorHigh`: colours from bottom to top
- `renderScale`: lower it for more FPS

## What's different from the original

- Folded curtains with rays, and red haze above the green
- Jupiter has emission inside the oval, plus the footprints of Io, Europa and Ganymede
- Saturn has a spiral oval
- Uranus and Neptune have patches around their tilted magnetic poles, based on Hubble and JWST observations
- Less grain, fewer dark outlines

## Credits and licence

Original mod (c) 2026 HereComesTheBoom. They didn't make or endorse this version, so please report bugs here and not to them.

Licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/), same as the original.
