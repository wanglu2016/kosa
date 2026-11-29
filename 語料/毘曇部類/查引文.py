"""按卷搜尋引文，列出命中範圍及未經正規化的 CBETA 原行。"""
import argparse
import bisect
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PUNCT = re.compile(r"[\s，。；：、！？「」『』（）《》〈〉“”‘’…—,.!?;:]+")


def passages(path, needle):
    rows = path.read_text(encoding="utf-8").splitlines()
    ends = []
    words = []
    length = 0
    for row in rows:
        _, body = row.split("║", 1)
        word = PUNCT.sub("", body)
        words.append(word)
        length += len(word)
        ends.append(length)
    full = "".join(words)
    pos = full.find(needle)
    while pos >= 0:
        first = bisect.bisect_right(ends, pos)
        last = bisect.bisect_right(ends, pos + len(needle) - 1)
        yield rows[first:last + 1]
        pos = full.find(needle, pos + 1)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    books = sorted(p.name for p in ROOT.iterdir() if re.fullmatch("[TX][0-9]{4}", p.name))
    parser.add_argument("引文")
    parser.add_argument("--經號", choices=books, metavar="T1558", help="限定一部典籍")
    args = parser.parse_args()
    needle = PUNCT.sub("", args.引文)
    if not needle:
        parser.error("請輸入含正文的引文")
    found = False
    for book in [args.經號] if args.經號 else books:
        for path in sorted((ROOT / book).glob("*.txt")):
            for rows in passages(path, needle):
                print(f"{book}/{path.name}")
                print("\n".join(rows))
                found = True
    return 0 if found else 1


if __name__ == "__main__":
    raise SystemExit(main())
