+++
date = "2026-12-31"
title = "Sald-A-Boom #5: Ports"
tags = ["sald-a-boom", "electronics", "3d", "fusion", "prusa"]
+++

It's time to think about where I would insert a micro SD card and possibly how I would recharge the sax.

The previous prototype had the micro SD placed internally. This became a problem because I had to disassemble the whole sax just to update one song or correct a volume/pitch problem.

Also, I had exposed the Arduino USB port to let me both recharge and reprogram the board. The USB recharge port was fine. The reprogramming was pretty much useless because I often needed to reach other internal hardware to properly debug an issue.

I went for a USB-C recharge port, no programming, plus exposing the micro SD card externally.

## Reclaiming space

I always prefer to keep the thing I'm modifying as untouched as possible. This way I could change my mind later on and maybe make other, more hardcore permanent decisions, if required.

Exposing 2 differently-shaped ports means I need 2 differently-shaped holes. Also, I use off-the-shelf boards for both the micro SD card and USB-C charging (a BMS board), so I need to make room to accommodate and lock those two.

The Bontempi Saxophone is made of 3 different pieces: 2 half-sections and a battery holder on the bottom. Having a 3D printer, I can happily replace the whole battery holder with a custom part that can accommodate both boards millimetrically and also expose their ports.

Below the original battery holder, disassembled:

<div class="img-row">
  <div>{{< img "bontempi_batteries_1.jpg" "Bontempi Saxophone original battery container part" >}}</div>
  <div>{{< img "bontempi_batteries_2.jpg" "Bontempi Saxophone original battery container part" >}}</div>
</div>

## Saxophones have curves

To recreate the shape in Fusion took more time than expected.

Like any other 3D-print noob, I went to YouTube to hunt for the right video that would explain to me the perfect way to recreate a curved shape with just manual measurements.

There's no such thing, obviously. Bummer.

I made multiple attempts using different methods seen in different videos: reference image, simplifying the shape, 3D-scanned surface. All those attempts led to the Fusion project being too complex to fine-tune, or just barely editable after some edits.

Until... I had the idea of "slicing" the part (figuratively), and measuring the arc for the slices, and then connecting them. This turned out fantastic!

{{< img "sax_a_boom_fusion.gif" "Sax-A-Boom bottom reconstruction on AutoDesk Fusion" >}}

After 2 test prints I almost had the perfect replacement.

## [Danger! High Voltage](https://www.youtube.com/watch?v=R-FxmoVM7X4)

I had put both boards at the edges, plus a modestly sized 1S lithium battery at the center, inside the shell.

<div class="img-row">
  <div>{{< img "sald_a_boom_ports_1.jpg" "" >}}</div>
  <div>{{< img "sald_a_boom_ports_2.jpg" "" >}}</div>
</div>

The wiring of this "homemade battery pack" is mostly boring. The micro SD pins are practically wired directly to the Pico's pins. The battery is wired to the BMS, and then the BMS exposes 2 wires for the power.

---

## Sald-A-Boom series

| # | Post | Date |
|---|------|------|
| 1 | [Sald-A-Boom #1: Arduino]({{< relref "/posts/2025/sald-a-boom-1-arduino/" >}}) | 2025-09-06 |
| 2 | [Sald-A-Boom #2: Project Restart]({{< relref "/posts/2026/sald-a-boom-2-restart/" >}}) | 2026-12-08 |
| 3 | [Sald-A-Boom #3: Raspberry Pi Pico]({{< relref "/posts/2026/sald-a-boom-3-pico/" >}}) | 2026-12-13 |
| 4 | [Sald-A-Boom #4: Buttons Matrix]({{< relref "/posts/2026/sald-a-boom-4-buttons/" >}}) | 2026-12-27 |
| 5 | [Sald-A-Boom #5: Ports]({{< relref "/posts/2026/sald-a-boom-5-ports/" >}}) (you are here) | 2026-12-31 |
