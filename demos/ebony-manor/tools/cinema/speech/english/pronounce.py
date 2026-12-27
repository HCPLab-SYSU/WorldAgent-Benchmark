"""用模型包附带的英式词典给台本注音。未收录的词和多音词在这里校订。"""

from pathlib import Path
import re

LEXICON = "lexicon-gb-en.txt"
LEXICON_SHA256 = "c4cbb37316f62210dff52718a7afcaae24f50c032cc75ab47ae67b831d1049e7"
# 与模型包一致，I、Q、Y、W、A 等代表双元音。
WORDS = {
    "patients": "pˈAʃᵊnts",
    "begged": "bˈɛɡd", "tapped": "tˈapt", "copying": "kˈɒpiɪŋ",
    "roy": "ɹˈY", "irene": "Iɹˈiːn", "fenn": "fˈɛn",
    "frightens": "fɹˈItᵊnz", "rimmed": "ɹˈɪmd", "spilt": "spˈɪlt",
    "asked": "ˈɑːskt", "laughed": "lˈɑːft", "copied": "kˈɒpid",
    "royalties": "ɹˈYəltiz", "answered": "ˈɑːnsəd", "lived": "lˈɪvd",
    "threatened": "θɹˈɛtᵊnd", "apologies": "əpˈɒləʤiz", "raisins": "ɹˈAzᵊnz",
    "flowerpots": "flˈWəpɒts", "opened": "ˈQpᵊnd", "expired": "ɪkspˈIəd",
    "should've": "ʃˈʊdəv", "mentioned": "mˈɛnʃᵊnd", "passed": "pˈɑːst",
    "what's": "wˈɒts", "that's": "ðˈats", "where's": "wˈɛːz",
    "a": "ə", "an": "ən", "and": "ənd", "of": "əv",
}
TOKEN = re.compile(r"[a-z]+(?:'[a-z]+)*|[.,!?:;…]|[^\s]")
VOWEL = re.compile("[ˈˌ]*[aɑɒɔæɛəɜɪʌiuʊIAWQY]")


def load(model: Path):
    lexicon = {}
    for line in (model / LEXICON).read_text(encoding="utf8").splitlines():
        word, *phonemes = line.split()
        lexicon[word] = "".join(phonemes)
    return {**lexicon, **WORDS}


def pronounce(word, lexicon):
    if word in lexicon:
        return lexicon[word]
    if word.endswith("'s") and word[:-2] in lexicon:
        base = lexicon[word[:-2]]
        return base + ("ɪz" if base[-1] in "szʃʒʧʤ" else "s" if base[-1] in "ptkfθ" else "z")
    raise ValueError(f"未收录 {word!r}")


def phones(text, lexicon):
    s = text.lower().translate(str.maketrans({"’": "'", "‘": "'", "“": '"', "”": '"'}))
    s = re.sub(r"\b(mr|mrs|dr|ms)\.", r"\1", s)
    s = re.sub(r"\.{3,}|…+", "…", s)
    s = re.sub(r"—+|–+", ", ", s)
    s = re.sub(r"(?<![a-z])'|'(?![a-z])|[\"()]", "", s).replace("-", " ")
    words = TOKEN.findall(s)
    values = [pronounce(w, lexicon) if re.match("[a-z]", w) else w for w in words]
    # 不把数字、奇异标记或漏译汉字默默删掉。
    for i, w in enumerate(words):
        if not re.fullmatch(r"[a-z']+|[.,!?:;…]", w):
            raise ValueError(f"须写出读法 {w!r}")
        prev = words[i-1] if i else ""
        nxt = words[i+1] if i+1 < len(words) else ""
        if w == "the" and nxt and VOWEL.match(values[i+1]):
            values[i] = "ðiː"
        elif w == "to" and nxt[:1].isalpha() and not VOWEL.match(values[i+1]):
            values[i] = "tə"
        elif w == "for" and nxt[:1].isalpha():
            values[i] = "fəɹ" if VOWEL.match(values[i+1]) else "fə"
        elif w == "wind" and (prev == "to" or nxt in {"it", "up"} or words[i+1:i+3] == ["the", "spring"]):
            values[i] = "wˈInd"
        elif w == "used" and nxt == "to":
            values[i] = "jˈuːst"
        elif w == "close" and prev == "to":
            values[i] = "klˈQz"
        elif w == "read" and prev in {"mother", "had", "she", "he", "already"}:
            values[i] = "ɹˈɛd"
    return re.sub(r" ([.,?!:;…])", r"\1", " ".join(values))
