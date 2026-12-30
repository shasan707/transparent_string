# Aether Strings

Play a guitar or a harp made of light, in the air, with your webcam.

**Try it: https://transparent-string.vercel.app**

Your hands are tracked in the browser, glowing strings are drawn over the camera picture, and a string sounds when a fingertip crosses it. The video never leaves your computer.

## How to play

- **Strum or pluck** – sweep a fingertip across the strings over the guitar body. Faster motion plays louder.
- **Chords** – rest your other hand on the neck. Where your palm sits picks the chord.
- **Summon** – pinch thumb and index finger on both hands, pull them apart, and let go. The instrument re-forms between your hands.
- **Closed fist** – passes through the strings silently.
- **Harp** – switch instrument at the top; any fingertip plucks.
- **No camera?** Choose "Try with the mouse". Keys: `1`–`6` chords, `M` instrument, `F` fullscreen, `H` hide controls, `R` reset position.

Works best in Chrome or Edge on a laptop or desktop, with your hands about an arm's length or more from the camera.

## Run it locally

On Windows, double-click `start.bat`. Anywhere else:

```
python -m http.server 8137
```

then open http://localhost:8137/. Browsers only allow camera access on `localhost` or `https`, so opening `index.html` directly from disk will not work.

## How it works

Everything is in `index.html`, with no build step.

- **Hand tracking** – MediaPipe Hand Landmarker, loaded from a CDN, gives 21 points per hand.
- **Plucking** – a string is plucked when a fingertip moves from one side of it to the other.
- **Sound** – each pluck is synthesised with the Karplus-Strong algorithm through the Web Audio API.
- **Drawing** – a canvas layered over the mirrored video.
