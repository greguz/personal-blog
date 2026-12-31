+++
date = "2026-12-08"
title = "Sald-A-Boom #2: Project Restart"
tags = ["sald-a-boom", "music", "raspberry", "pi", "pico", "electronics"]
+++

I felt confident that knowing a bit of electronics and also being a decent coder would've let me create a simple musical toy easily enough.

Oh boy. Being naive is bad enough already, but being a naive programmer is the worst.

## Mom? I need that toy!

I'm the lead guitarist of a somewhat unconventional [Metallica cover band](https://www.saldatura.band/). Being a programmer also meant being the tech guy. _There's no choice..._

More often than not, I found myself dreaming of having a super-customized silliness-filled piece of hardware to use on our live shows. The main goal is always having fun!

The problem is always this one:
<details>
<summary>Who's gonna build the thing?</summary>
Me
</details>

The plan was to have a sax toy that plays anything from a micro SD card. The rule was that I had to code. The nice addition was learning something alongside the road.

1. Make yet another [Sax-A-Boom](https://www.youtube.com/watch?v=cLmCJKT5ssw) clone.
2. Add support for common audio formats.
3. Use the sax during live shows and have fun!

_"SIMPLE"_

## MVP (Minimum Viable Plaster)

Searching "Arduino play audio SD library", I found [`ArduinoSound`](https://github.com/arduino-libraries/ArduinoSound).

Grabbed the lower-priced supported board and the first sax toy I found on Amazon Italia. Junked everything inside the empty sax shell and coded a small Arduino script that implements different playback modes (toggle blow sensor, auto replay, keyboard simulation).

It was ok-ish... I even 3D-printed a customized piece to get rid of some useless barriers inside the toy.

{{< img "sald-a-boom-mvp.jpg" "A lot of boxes" >}}

I wasn't satisfied.

The only "major" challenge was understanding how to code a button matrix because the sax toy was using one. Everything else was handled directly by the `ArduinoSound` library. No audio buffer, no file parsing, no low-level stuff basically...

## Enter Qualcomm

During the peak season of my dissatisfaction, Qualcomm acquired Arduino.

I didn't like that move. I never saw Qualcomm as a good fit for a big Open-Source/Open-Hardware community.

This was my personal breaking point: I need to rewrite everything from scratch and reclaim the ownership of my sax from the dirty hands of Qualcomm!

> Note from the author: you shouldn't take those words too literally. I'm not a political warrior, and this is just a blog read by no one except me and you.

## Big boys league

This time I would've chosen a big-boy microcontroller. No more Arduino safety nets! No more no-setup compilers! No more support for basically every major operating system and/or editor!

<details>
<summary>...</summary>
Fuck.
</details>

The choice was made literally in seconds: **Raspberry Pi Pico**.

If you follow the retro-modding scene (YouTube, Reddit, various Discord servers, etc.), you would've noticed that the RP2040 and its big brother, the RP2350, are being used for literally everything:
- custom animation displays
- hardware compatibility between different generations
- universal USB-PD power supplies for old consoles
- various hardware addons for consoles
- homebrew and side-loaders

I think it could be used as a sax toy, right?

## I should write more often

The [GitHub project](https://github.com/greguz/sald-a-boom) already contains the new RPi Pico codebase, and I can happily say that the sax is working wonderfully during live shows! I also added new features and reworked the 3D-printed parts for better aesthetics.

This revision was a long journey for me, and I never found the right mood to make me write multiple blog posts about that.

Almost a full year later, here we are! (yay me)

I swear that I'm going to add multiple posts in the near future, documenting all interesting aspects I find interesting enough to be talked about.

Giacomo, _out!_

---

## Sald-A-Boom series

| # | Post | Date |
|---|------|------|
| 1 | [Sald-A-Boom #1: Arduino]({{< relref "/posts/2025/sald-a-boom-1-arduino/" >}}) | 2025-09-06 |
| 2 | [Sald-A-Boom #2: Project Restart]({{< relref "/posts/2026/sald-a-boom-2-restart/" >}}) (you are here) | 2026-12-08 |
| 3 | [Sald-A-Boom #3: Raspberry Pi Pico]({{< relref "/posts/2026/sald-a-boom-3-pico/" >}}) | 2026-12-13 |
| 4 | [Sald-A-Boom #4: Buttons Matrix]({{< relref "/posts/2026/sald-a-boom-4-buttons/" >}}) | 2026-12-27 |
| 5 | [Sald-A-Boom #5: Ports]({{< relref "/posts/2026/sald-a-boom-5-ports/" >}}) | 2026-12-31 |
