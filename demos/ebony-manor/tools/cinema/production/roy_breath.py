"""黑屏中罗伊想喊人，只有气音。原声切片由本项目中文配音环境生成。"""
from pathlib import Path

import numpy as np
from scipy import signal
from scipy.io import wavfile


def breath(rng, t):
    rate, raw = wavfile.read(Path(__file__).with_name("roy-air.wav"))
    assert rate == 24000 and raw.shape == (19200,)
    ha, he, hu, onset = raw.astype(float).reshape(4, -1)
    work_rate = round(1 / (t[1] - t[0]))
    frequencies = np.fft.rfftfreq(work_rate, 1 / work_rate)

    def band(x, low, high):
        sos = signal.butter(3, [low, high], btype="bandpass", fs=rate, output="sos")
        return signal.sosfilt(sos, x)

    def envelope(x, times, values):
        return np.interp(x, times, values, left=0, right=0)

    def air(src, at, seconds, curve, rise, gain):
        # 保留罗伊喉擦音的频谱，用独立相位去掉声码器在低频的周期性起伏。
        b = band(src, 630, 5600)
        f = frequencies
        bins = np.fft.rfftfreq(len(b), 1 / rate)
        spectrum = np.interp(f, bins, np.abs(np.fft.rfft(b * np.hanning(len(b))))) ** .44
        progress = (t - at) / seconds
        mask = (progress >= 0) & (progress <= 1)
        segment = np.zeros_like(t)
        for u in np.arange(7) / 6:
            # 吸气时逐渐张嘴，呼气时反向收拢。相邻窗等功率交叠。
            a = u if rise else 1. - u
            timbre = spectrum * (.56 * np.exp(-((f - 670 - 170*a) / 208)**2)
                                 + np.exp(-((f - 1170 - 315*a) / 323)**2)
                                 + .35 * np.exp(-((f - 2310 - 125*a) / 430)**2)
                                 + .125 * np.exp(-((f - 3700) / 900)**2))
            y = np.fft.irfft(timbre * np.exp(2j * np.pi * rng.uniform(size=len(f))))
            window = np.cos(np.pi / 2 * np.clip((progress[mask] - u) * 6, -1, 1))
            segment[mask] += y[:mask.sum()] / y.std() * window
        return gain * segment * envelope(progress, *zip(*curve))

    inhale = [(0, 0), (.08, .16), (.25, .65), (.38, 1), (.54, .71), (.66, .85), (.85, .31), (1, 0)]
    release = [(0, 0), (.1, .66), (.22, 1), (.34, .57), (.51, .40), (.57, .45), (.83, .11), (1, 0)]
    x = air(he, .09, .44, inhale, True, .8)
    x += air(ha, .19, .29, inhale, True, .4)
    x += air(ha, .485, .268, release, False, .68)
    # 只保留 133 毫秒尚未形成完整元音的喉音，随后闭合，再漏出一口轻气。
    throat = band(onset, 175, 3900)
    u = (t - .488) * 1.01
    level = envelope(u, [0, .022, .082, .108, .125, .162, .178, .189], [0, .26, .95, .57, .8, 1, .36, 0])
    shut = envelope(t, [.52, .565, .606, .63, .653], [0, .98, 1, .38, 0])
    x += .47 * level * np.interp(u * rate, np.arange(len(throat)), throat / throat.std()) * shut
    x += air(he, .827, .701, release, False, .27)
    x += air(hu, 1.023, .86, release, False, .097)
    return 2.5 * np.tanh(x / 2.5)
