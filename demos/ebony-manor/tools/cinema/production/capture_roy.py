"""用项目中文配音环境重录罗伊未完成的起音。仓库根目录执行，参数为 Kokoro 模型目录。
ONNX 声码器本身包含随机采样。保留本次选定的四个原声切片作为可复现混音的源文件。
"""
from pathlib import Path
import sys
import numpy as np
from scipy.io import wavfile

sys.path.insert(0, str(Path("tools/cinema/speech").resolve()))
from render import Studio, CAST, RATE

if __name__ == "__main__":
    studio = Studio(Path(sys.argv[1]), 2)
    voice = studio.names.index(CAST["detective"][0])
    # 取前三条喉擦音，第四条仅取将要发声前后的短片段。
    pieces = [("哈", 325, 525), ("呵", 326, 526), ("呼", 312, 512),
              ("呃", 423, 623)]
    source = []
    for word, start, end in pieces:
        ps = studio.phonemes(dict(text=word+"……", id="air", speaker="detective"))
        pcm = studio.model.run(["audio"], {
            "tokens": np.array([[0, *(int(studio.vocab[p]) for p in ps), 0]], np.int64),
            "style": studio.styles[voice, len(ps)-1:len(ps)],
            "speed": np.array([.85], np.float32)
        })[0].ravel()[start*24:end*24]
        pcm = pcm * (.72 / np.max(np.abs(pcm)))
        source.append(pcm)
    dest = Path(__file__).with_name("roy-air.wav")
    if dest.exists():
        raise FileExistsError(dest)
    wavfile.write(dest, RATE, np.rint(np.concatenate(source)*32767).astype("<i2"))
