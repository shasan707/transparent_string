# Transparent Strings

A see-through guitar and harp drawn over your webcam picture, played with your hands.

**Try it: https://transparent-string.vercel.app**

The guitar hangs on your body and moves with you. Each string has its own colour and plays a recorded guitar note when your pick crosses it. The video never leaves your computer.

## How to play

- **Stand back** – once the camera can see your shoulders, the guitar hangs on your body, sized to you. Seeing down to your waist gives the best fit.
- **Strum** – pinch thumb and index finger as if holding a pick, then sweep across the strings over the guitar body. Faster motion plays louder. An open hand passes through silently.
- **Chords** – rest your other hand on the neck. Where your palm sits picks the chord, and coloured dots on the fretboard show the real fingering.
- **Mute** – lay your open hand on the strings.
- **Harp** – switch instrument at the top; any fingertip plucks.

Settings let you pluck with fingertips instead of a pick, switch between steel, nylon and synthesised sound, play left-handed, and change the guitar's size and opacity. Dragging the guitar with the mouse places it by hand and turns body-following off.

**No camera?** Choose "Try with the mouse". Keys: `1`–`6` chords, `M` instrument, `F` fullscreen, `H` hide controls, `R` reset position.

Works best in Chrome or Edge on a laptop or desktop.

## Run it locally

On Windows, double-click `start.bat`. Anywhere else:

```
python -m http.server 8137
```

then open http://localhost:8137/. Browsers only allow camera access on `localhost` or `https`, so opening `index.html` directly from disk will not work.

## How it works

Everything is in `index.html`, with no build step.

- **Tracking** – MediaPipe Hand Landmarker gives 21 points per hand, and Pose Landmarker gives the shoulders and hips the guitar hangs from. Both run in the browser.
- **Plucking** – a string is plucked when the pick (or a fingertip) moves from one side of it to the other.
- **Sound** – recorded notes from the FluidR3 GM soundfont (MIT licence), loaded from the [midi-js-soundfonts](https://github.com/gleitz/midi-js-soundfonts) project. If they cannot be loaded, strings are synthesised with the Karplus-Strong algorithm instead.
- **Drawing** – the guitar is painted on a canvas over the mirrored video, and erased wherever a hand or forearm is so your arms appear in front of it.
