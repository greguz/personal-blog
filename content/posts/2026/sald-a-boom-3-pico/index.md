+++
date = "2026-12-13"
title = "Sald-A-Boom #3: Raspberry Pi Pico"
tags = ["sald-a-boom", "music", "raspberry", "pi", "pico", "electronics", "c"]
+++

You have a Raspberry Pi Pico, and you want to build a Sax-A-Boom clone. Where should you start?

{{< img "jack.gif" "Black, Jack" >}}

## Neighbors are happy

It's a sax. It must emit some kind of controlled noise. Let's say it needs to know how to output audio.

But which kind of output? Analog or digital? Optimized for power consumption or quality? Circuit size? Coding effort?

Knowing that I knew very little about audio circuits, I started looking for other Pico-based projects to see how other people had tackled a similar problem.

## Me dump, Internet poeple smart

I found different useful projects on Skynet. Lots of them used I2C over PIO (Programmable I/O, a Raspberry Pi Pico hardware feature) to handle audio input/output streams. I even found multiple libraries that implement that.

I wasn't completely sold. The complexity of having a digital protocol (I2C) didn't fit well with a child's toy. Also, I didn't have an I2C amplifier at home.

It wasn't until after digging a bit more among GitHub projects that I found a series of different mini-projects for the Pico done by [Greg Chadwick](https://gregchadwick.co.uk/blog/playing-with-the-pico-pt3/). One approach it used was to put a simple low-pass filter after a PWM output to create a primordial line-output (1V) to feed an amplified speaker.

The whole circuit was just a bunch of common components:

{{< img "rc_filter.jpg" "RC filter circuit" >}}

I can put a low-power class D amplifier right after the filter to drive the sax speaker.

## Every output needs an input

Now we have a way to disturb other poeple's ears. Now we need to choose what we want to disturb other poeple with.

Luckily, a micro SD is driven by a 3.3V signal, as is the case with the Raspberry Pi Pico. This means I can hook the micro SD directly to the microcontroller using one of its SPI hardware channels.

There's still another choice to make: how do we store audio?

Looking again at the Greg Chadwick examples, I learned that a WAVE file is just a sequence of amplitudes that represent an audio wave at a fixed frequency. Optionally, it also has multiple channels, different precisions, and a bunch of other features.

AKA: storing raw WAVE audio can be simplified to a simple array of numbers.

```c
#define QUACK_SAMPLES 10630 // array length, also number of WAVE samples

const uint8_t quack_buffer[QUACK_SAMPLES] = {
    0x80, // half-point, speaker is at rest
    0x89, // start moving onward
    0x91,
    0x99,
    0x9b, // peak point until now
    0x9a, // start moving the speaker backward
    // ...rest of the audio file
```

So outputting the audio to the PWM pin becomes a simple proportion between the WAVE value and the PWM value:

```c
// map a WAVE sample (0..255) to a PWM duty cycle (0..65535)
function wave_to_pwm(sample):
    return sample * 65535 / 255

function play_buffer(buffer, sample_rate):
    for each sample in buffer:
        set_pwm_duty(wave_to_pwm(sample))
        // TODO: sleep for 1 / sample_rate
```

There's still the synchronization problem: I need to push a sample at the correct rate.

Let's simplify the whole thing to the extreme: just one specific WAVE format, the 8-bit PCM 16 KHz. AKA: I need to output an 8-bit integer at a frequency of 16 KHz.

This means I can configure the Pico PWM channel to cycle at that specific frequency, and just write one byte on every PWM interrupt request.

```c
// Use GPIO 6 to output audio (PWM).
#define AUDIO_PIN 6

int audio_pin_slice;

// This is the current position in your audio data.
int cur_sample = 0;

void pwm_irh() {
    pwm_clear_irq(audio_pin_slice);

    pwm_set_gpio_level(AUDIO_PIN, quack_buffer[cur_sample++]);

    if (cur_sample >= QUACK_SAMPLES) {
        cur_sample = 0;
    }
}

int main() {
    stdio_init_all();

    gpio_set_function(AUDIO_PIN, GPIO_FUNC_PWM);

    audio_pin_slice = pwm_gpio_to_slice_num(AUDIO_PIN);

    pwm_clear_irq(audio_pin_slice);
    pwm_set_irq_enabled(audio_pin_slice, true);
    irq_set_exclusive_handler(PWM_IRQ_WRAP, pwm_irh);
    irq_set_enabled(PWM_IRQ_WRAP, true);

    pwm_config config = pwm_get_default_config();

    // It divides the Pico's PWM clock.
    //
    // 8-bit PCM 16 KHz:
    //
    // 125 MHz
    // ÷ divider
    // ÷ 256
    // = 16 KHz
    //
    // divider = 30.517578125
    pwm_config_set_clkdiv(&config, 30.5f);

    // PWM value is an 8-bit value (from 0 to 255).
    pwm_config_set_wrap(&config, 255);

    pwm_init(audio_pin_slice, &config, true);

    // TODO: inputs and other logic (like start/stop audio)
```

> WARNING: this is wrong because the resulting PWM frequency is NOT filtered out by the low-pass filter. I learned this after having a fully working prototype on my hands. Future posts will explain this funny thing in detail.

---

## Sald-A-Boom series

| # | Post | Date |
|---|------|------|
| 1 | [Sald-A-Boom #1: Arduino]({{< relref "/posts/2025/sald-a-boom-1-arduino/" >}}) | 2025-09-06 |
| 2 | [Sald-A-Boom #2: Project Restart]({{< relref "/posts/2026/sald-a-boom-2-restart/" >}}) | 2026-12-08 |
| 3 | [Sald-A-Boom #3: Raspberry Pi Pico]({{< relref "/posts/2026/sald-a-boom-3-pico/" >}}) (you are here) | 2026-12-13 |
| 4 | [Sald-A-Boom #4: Buttons Matrix]({{< relref "/posts/2026/sald-a-boom-4-buttons/" >}}) | 2026-12-27 |
| 5 | [Sald-A-Boom #5: Ports]({{< relref "/posts/2026/sald-a-boom-5-ports/" >}}) | 2026-12-31 |
