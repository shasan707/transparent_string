# Transparent Strings

A guitar made of clear water, drawn over your webcam picture and played with your hands the way a real guitar is: one hand frets, the other plucks. There is a harp too.

**Try it: https://transparent-string.vercel.app**

The guitar hangs on your body and moves with you. Each string has its own colour and plays a recorded guitar note. The video never leaves your computer.

## How to play

- **Stand back** – once the camera can see your shoulders, the guitar hangs on your body, sized to you. Standing so the camera sees you from the waist up makes the neck bigger and the fingering easier to see.
- **Picking hand** – hold it over the strings. The thumb (p) plays the bass string; the index (i), middle (m) and ring (a) fingers each play one of the three thin strings. Flick a finger toward your palm to sound its string. Faster flicks are louder.
- **Chord hand** – numbered dots on the neck show where each fingertip goes (1 = index … 4 = little finger). A dot turns green when your finger is on it. A close-up of the first five frets, bottom left, shows the dots and your tracked fingertips. A string whose finger is not in place sounds open, as on a real guitar.
- **Practice loop** – hold the chord, pluck four notes, then lift your hand: the next chord in the set appears.
- **Harp** – switch instrument at the top; any fingertip plucks.

### Settings

- **Chord hand** – *Finger shapes* (above) or *Slide along the neck*, where the position of your palm picks the chord and it is held for you.
- **Pluck with** – thumb and three fingers, a pinched pick for strumming, any fingertip, or the index finger only.
- **Thumb plays** – the chord's bass string, or whichever of the three thick strings the thumb is over.
- **Finger sensitivity** – how small a finger movement counts as a pluck. Lower it if notes sound by themselves.
- **Look** – clear water or wood. **Opacity** sets how strongly the water shows.
- Sound (steel, nylon, synthesised), left-handed, size, finger-tracking overlay.

Dragging the guitar with the mouse places it by hand and turns body-following off.

**No camera?** Choose "Try with the mouse". Keys: `1`–`6` chords, `M` instrument, `F` fullscreen, `H` hide controls, `R` reset position, `Space` strum.

Works best in Chrome or Edge on a laptop or desktop.

## What a webcam can and cannot check

The tracker knows which finger moved much better than exactly where a fingertip is. So plucking is decided per finger, and a chord finger counts as in place when it is at the right fret and close to the right string; neighbouring strings are too close together on screen to tell apart. It cannot feel finger pressure. This teaches chord shapes, which finger plays which string, and timing, not clean fretting on a real instrument.

## Run it locally

On Windows, double-click `start.bat`. Anywhere else:

```
python -m http.server 8137
```

then open http://localhost:8137/. Browsers only allow camera access on `localhost` or `https`, so opening `index.html` directly from disk will not work.

## How it works

Everything is in `index.html`, with no build step.

- **Tracking** – MediaPipe Hand Landmarker gives 21 points per hand, and Pose Landmarker gives the shoulders and hips the guitar hangs from. Both run in the browser.
- **Plucking** – in fingerstyle, a finger plucks when its tip closes quickly toward the heel of the hand. With a pick or fingertips, a string is plucked when the probe crosses it.
- **Fretting** – each chord has a fingering; a string takes its fretted note only while that finger's tip is within tolerance of its target.
- **Sound** – recorded notes from the FluidR3 GM soundfont (MIT licence), loaded from the [midi-js-soundfonts](https://github.com/gleitz/midi-js-soundfonts) project. If they cannot be loaded, strings are synthesised with the Karplus-Strong algorithm instead.
- **Drawing** – a WebGL shader treats the guitar's outline as a rounded pool of water: it bends the camera picture where the surface slopes, lights the rim and sends a ripple out from each plucked string. Strings, markers and labels are drawn on a canvas above it, and the instrument is erased wherever a hand or forearm is so your arms appear in front of it.
