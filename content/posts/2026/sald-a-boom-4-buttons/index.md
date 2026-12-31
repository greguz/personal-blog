+++
date = "2026-12-27"
title = "Sald-A-Boom #4: Buttons Matrix"
tags = ["sald-a-boom", "electronics"]
+++

I always wondered how many buttons could be handled by tiny boards without having one digital pin per button, and reusing a saxophone toy for children forced me to implement one of the common ways used to solve this issue: a button matrix.

## Reusing hardware components

This toy, luckily, had a pretty decent keyboard: sturdy, colorful, and without strange electronics attached to it.

{{< img "bontempi_keyboard.jpg" "Bontempi Baby Saxophone keyboard" >}}

A quick research of "8 buttons with 6 pins" revealed the existence of the button-matrix technique. It consists of using `N` row pins and `M` column pins to read `N x M` buttons, driving one column at a time and reading all the rows.

> It's much simpler to [implement](https://github.com/greguz/sald-a-boom/blob/master/core/buttons.c) than describing it.

Looking at the shape of the circuit confirmed to me that I was going in the right direction:

{{< img "keyboard_traces.jpg" "Keyboard circuit traces" >}}

Diodes are the only components I was missing, but they could be added later. Diodes are required to prevent floating inputs when pressing multiple buttons at the same time.

## Button mashing is bad

To let the user push any button combination, I would have needed one diode per button.

Too bad I only had 3 diodes. **:P**

But... We could cheat! And also accept some limitations consequently.

If you open any semi-decent "buttons tutorial", it should say that you can't trust any button to be electrically perfect. This means that sometimes the button presents an unstable state, and this will also impact the application.

A solution is to wait for the signal to stabilize after N microseconds, and only then "accept" the button's reading.

Now combine this with putting diodes only on one "axis" of the button matrix, and you'll have different "sections" of the matrix that can be pressed at the same time without any problem:

{{< img "keyboard_schematic.jpg" "Keyboard circuit schematic" >}}

The previous schematic shows 2 colored groups, with their respective diodes. This circuit lets any button from the red group work with any button from the blue group, and the software part prevents the remaining unstable combinations from being used.

And that's good enough for a toy!


---

## Sald-A-Boom series

| # | Post | Date |
|---|------|------|
| 1 | [Sald-A-Boom #1: Arduino]({{< relref "/posts/2025/sald-a-boom-1-arduino/" >}}) | 2025-09-06 |
| 2 | [Sald-A-Boom #2: Project Restart]({{< relref "/posts/2026/sald-a-boom-2-restart/" >}}) | 2026-12-08 |
| 3 | [Sald-A-Boom #3: Raspberry Pi Pico]({{< relref "/posts/2026/sald-a-boom-3-pico/" >}}) | 2026-12-13 |
| 4 | [Sald-A-Boom #4: Buttons Matrix]({{< relref "/posts/2026/sald-a-boom-4-buttons/" >}}) (you are here) | 2026-12-27 |
| 5 | [Sald-A-Boom #5: Ports]({{< relref "/posts/2026/sald-a-boom-5-ports/" >}}) | 2026-12-31 |
