# Numberblocks Play 🟥🟧🟨🟩🟦

A colourful, ad-free SwiftUI app for young children, inspired by the
*Numberblocks* TV show. Each number is a cute character made of stacked,
googly-eyed blocks. The app talks out loud (using the built-in speech voice —
**no audio files needed**) and buzzes gently so kids learn by tapping.

Built for ages roughly 2–6: big buttons, bright colours, no menus to get lost
in, portrait-friendly, and works on **iPhone and iPad**.

## Three play modes

| Mode | What your child does |
|------|----------------------|
| **Meet the Numberblocks** | Swipe through friends One → Ten. Tap *Count!* and each block lights up one at a time while the number is spoken. |
| **Build It!** | Tap **+** to add a block and grow into the next number, **−** to take one away. Teaches "one more / one less". |
| **Add Them Up!** | Pick two little Numberblocks, press *Add Them!* and watch them combine into their sum. Hears "two plus three equals five". |

## How to run it

You need a Mac with **Xcode 15 or newer** (free from the Mac App Store).

1. Open `NumberBlocks/NumberBlocks.xcodeproj` in Xcode.
2. Pick a simulator (e.g. *iPhone 15*) or your own iPhone/iPad from the device
   menu at the top.
3. Press **▶ Run** (or `Cmd-R`).

To put it on a real device, plug it in, select it, and in
**Signing & Capabilities** choose your free Apple ID as the *Team*. The bundle
id is `com.example.NumberBlocks` — change it if Xcode asks.

> Sound uses the device's text-to-speech voice, so make sure the device isn't
> on silent and the volume is up.

## Project layout

```
NumberBlocks/
├─ NumberBlocksApp.swift   App entry point
├─ ContentView.swift       Home screen + menu
├─ Numberblock.swift       The data: values, names, colours, fun facts
├─ NumberblockView.swift   Draws a character (cubes, face, arms)
├─ SoundManager.swift      Speaks numbers + haptics
├─ MeetView.swift          Meet & count mode
├─ BuildView.swift         Add/remove blocks mode
└─ AddView.swift           Combine two numbers mode
```

Everything is plain SwiftUI with no third-party dependencies, so it's easy to
tweak — change a colour in `Numberblock.swift`, add numbers past ten, or edit
the fun facts.
