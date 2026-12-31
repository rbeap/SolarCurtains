 <p align="center">
  <img
    width="100%"
    alt="Solar Curtains logo"
    src="https://github.com/user-attachments/assets/a71d8ec1-fb85-447c-9cc7-c29d6f61c5d9"
  />
</p>

<hr>

<p align="center">
  <img
    width="100%"
    alt="Solar Curtains showcase"
    src="https://github.com/user-attachments/assets/fb5b40aa-5987-48ac-bcce-bba0ab70c9f8"
  />
</p>

<hr>

This is a heavily modified version of [Realistic Volumetric Aurorae](https://github.com/HereComesTheBoom69/KSP-Realistic-Volumetric-Aurorae) by HereComesTheBoom.

## Requirements

- KSP 1.12.x, Windows
- [ModuleManager](https://github.com/sarbian/ModuleManager)

**Recommended**

- KSP Retooled (i did NOT test without it!)

## Supported planets

(I only tested Sol and Stock, the other configs are the old ones from my RVA fork. They should work but as I mentioned, they are untested as of now)

| Pack | Planets |
| --- | --- |
| Stock | Kerbin, Duna, Eve, Jool, Laythe |
| Sol | Earth, Jupiter, Saturn, Uranus, Neptune |
| OPM | Sarnus, Urlum, Neidon, Tekto |
| JNSQ Reborn | Kerbin, Duna, Eve, Jool, Laythe, Lindor |
| Promised Worlds | Bis, Donk, Dorau, Gurdamma, Lapat, Ovin, Glumo, Merbel |
| Cosmic Serenity | Sobek, Erebus, Icarus, Poseidon, Caelus, Enmy, Folie, Iris, Zephyra, Hai, Hundun, Laozi, Lingbao, Qi, Shan, Yang |
| KSS2 | Glacian, Iores, Teshyr, Vespin, Grav, Alva, Blalo, Elno, Ilve, Kaith, Novin, Brumal, Cald, Fumar, Gloam, Rime, Tirmun, Hetoo, Vael, Hydron |

## Installation

1. If you have Realistic Volumetric Aurorae, delete `GameData/RealisticVolumetricAurorae`.
2. Put the `SolarCurtains` folder in `GameData`.

## Settings

With Sol, the toolbar button turns the aurora on or off for the gas giants in real time (this is because they are actually not visible to the naked eye). With OPM, it picks between a realistic and a generic aurora for Urlum.

Everything else is in `SolarCurtains/Configs`, one file per planet. The ones you'll probably want:

- `brightness`: how bright it is
- `latCenter`: how close it sits to the poles (higher is closer)
- `altTopFraction`: how tall it is
- `baseAnimSpeed`, `stormAnimSpeed`: how fast it moves, normally and in storms
- `colorLow`, `colorMid`, `colorHigh`: colours from bottom to top
- `stormGlobal`: how much of the planet a strong storm covers with aurorae (0 = only the oval, 1 = everywhere)
- `stormGlobalFrom`: how strong a storm has to be for that, from 0 (every storm) to 0.6
- `stormGlobalBrightness`: how bright that is
- `stormRibbons`: how many ribbons cross it (0 = only the glow)
- `magneticTilt`: how far the magnetic pole is from the real one, in degrees. The oval sits around the magnetic one and goes round with the planet
- `turnsWithPlanet`: `yes`, or `no` if you want the pattern to keep facing the Sun
- `nightSide`, `nightShift`: how much brighter it is around midnight, and how many degrees further from the pole it reaches there (not on gas giants)
- `corotation`: how fast the pattern goes round compared to the planet (1 = with it, 0 = not at all). It is 1 if you leave it out
- `dawnSide`: `true` puts the bright side (`brightSide`) at dawn
- `patchiness`: how much bright patches come and go along the oval, 0 to 1 (gas giants have 0.6 if you leave it out)
- `ovalSway`: how much the oval sways in waves, 0 to 2 (gas giants have 1 if you leave it out, others 0)
- `curtainSpeed`: how fast the curtains, folds and rays travel along the oval (1 = normal, 0 = they stay in place, up to 3)

**Low FPS?** Set Quality in the toolbar window to Medium or Low. Auto does it by itself when the game drops below about 35 FPS. High also lights your ship with more and nicer lights, which costs a lot of FPS on big ships without Deferred

The aurora fades out when you get far away, so you don't see it from too far away. `visibleDistance` in `PluginData/Settings.cfg` is how many planet radii away it is gone (20), 0 turns that off

It also shows on the planet in the main menu. `mainMenu = false` in the same file turns that off

To get global storms on every planet, or on none, set `globalStorms` to `all` or `off` in `PluginData/Settings.cfg` (`planet` = whatever each config says)

## What's different from the original

- Significantly improved visuals
- Performance should be better as well
- Jupiter has emission inside the oval, plus the footprints of Io, Europa and Ganymede
- Jupiter has emission inside the oval, plus the footprints of Io, Europa and Ganymede (spots with a trailing chain, as Juno saw them, below where the moons really are)
- Saturn has a spiral oval
- Uranus and Neptune have patches around their tilted magnetic poles, based on Hubble and JWST observations
- Less grain, fewer dark outlines
- Global storms
- Tilt'em support

## Credits and licence

Original mod (c) 2026 HereComesTheBoom. They didn't make or endorse this version, so please report bugs here and not to them.

Licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/), same as the original

##### ps. claude did come in clutch
