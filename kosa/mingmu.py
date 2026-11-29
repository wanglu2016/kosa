"""名目與《俱舍萬字》覆蓋：本體/名目.kosa 的每個名在庫中是甚麼；《萬字》每一段在庫中有沒有著落。

  · 名目：「名目 段號 頭：成員、成員……」；成員可寫「萬字之名＝庫中之名」。
  · 一個名的地位：本體或型層的門值、定義、門、關係；別名；名目之頭；或只是「名」（已登記，尚無形式定義）。
  · 頭與成員都有形式定義時，在門值的組合上核對二者外延相同（只用本體的門與適用條件，不用命題）。
  · 覆蓋：全庫文件中「《俱舍萬字》段號」的引用，加上名目的段號，看《萬字》的 355 段各有沒有著落。
"""
from __future__ import annotations

import itertools
import json
import re
from dataclasses import dataclass, field
from pathlib import Path

from .kb import read_blocks, split_names, Ontology, Module
from .lang import KosaSyntaxError, parse_class
from .evaluate import class_holds_attrs

ROOT = Path(__file__).resolve().parent.parent
FILE = ROOT / "本體" / "名目.kosa"
WANZI = ROOT / "語料" / "俱舍萬字.json"
SCAN = ["本體", "型", "庫", "題庫", "模組", "案例"]
FORMAL = ("門值", "定義")


@dataclass
class Entry:
    para: str
    head: str
    members: list            # [(萬字之名, 庫中之名)]
    meta: dict
    line: int
    check: str = ""          # 定義相合 / 外延不同… / ""
    statuses: dict = field(default_factory=dict)


def load_entries(path: Path = FILE):
    out = []
    for head, kv, no in read_blocks(path):
        m = re.match(r"名目\s+(\d+(?:\.\d+)*)\s+(\S+?)：(.+)$", head)
        if not m:
            raise KosaSyntaxError(f"{path.name}:{no} 名目寫法應是「名目 段號 頭：成員、成員」：{head}")
        mem = []
        for raw in split_names(m.group(3)):
            a, _, b = raw.partition("＝")
            mem.append((a.strip(), (b or a).strip()))
        out.append(Entry(m.group(1), m.group(2), mem, kv, no))
    return out


class Registry:
    def __init__(self):
        from .xing import Layer
        self.L = Layer()
        self.base = Ontology.load(ROOT / "本體")
        self.lex = self.L.lex
        self.entries = load_entries()
        self.heads = {e.head for e in self.entries}
        self.stub = Module(path=FILE, onto=self.L.onto)
        self.stub.lex = self.lex
        for e in self.entries:
            e.statuses = {lib: self.status(lib) for _, lib in e.members}
            e.statuses[e.head] = self.status(e.head)
            e.check = self.consistency(e)

    def layer_of(self, name):
        b = self.base
        if name in b.defs or name in b.dims or name in b.rels or name in b.aliases or b.value_dim(name):
            return "本體"
        return "型層"

    def status(self, name):
        """(地位, 層)。地位：門值、定義、門、關係、類別、別名、名目、名。"""
        if name in self.lex.alias:
            return ("別名", self.layer_of(name))
        info = self.lex.kind.get(name)
        if info:
            kind = {"值": "門值", "定義": "定義", "門": "門", "關係": "關係", "類別": "類別"}.get(info[0], info[0])
            return (kind, self.layer_of(name))
        if name in self.heads:
            return ("名目", "")
        return ("名", "")

    # ── 外延核對 ──
    def _ce(self, name):
        return parse_class(name, self.lex)

    def consistency(self, e):
        hk = e.statuses[e.head][0]
        if hk not in FORMAL:
            return ""
        if not all(e.statuses[lib][0] in FORMAL for _, lib in e.members):
            return ""
        head = self._ce(e.head)
        mems = [self._ce(lib) for _, lib in e.members]
        dims = set(self.stub.class_dims(head))
        for c in mems:
            dims |= set(self.stub.class_dims(c))
        dims = sorted(dims)
        onto = self.L.onto
        doms = []
        for dn in dims:
            d = onto.dims[dn]
            doms.append(list(d.values) + (["—"] if d.applies else []))
        total = 1
        for x in doms:
            total *= len(x)
        if total > 300000:
            return "未核（組合太多）"
        bad = None
        for combo in itertools.product(*doms):
            attrs = dict(zip(dims, combo))
            if not self._admissible(attrs):
                continue
            h = class_holds_attrs(head, attrs, onto, self.lex, set())
            u = any(class_holds_attrs(c, attrs, onto, self.lex, set()) for c in mems)
            if h != u:
                bad = attrs
                break
        if bad is None:
            return "定義相合"
        shown = "、".join(f"{k}＝{v}" for k, v in bad.items() if v != "—")
        return f"外延不同（僅憑本體的門）：如 {shown}"

    def _admissible(self, attrs):
        onto = self.L.onto
        for dn, v in attrs.items():
            d = onto.dims[dn]
            if d.applies:
                ok = self.stub._applies_partial(d.applies, attrs)
                if (v == "—") == ok:
                    return False
            elif v == "—":
                return False
            if v in d.value_applies and not self.stub._applies_partial(d.value_applies[v], attrs):
                return False
        return True

    # ── 名的總表 ──
    def names(self):
        seen = {}
        for e in self.entries:
            for name in [e.head] + [lib for _, lib in e.members]:
                seen.setdefault(name, (e.statuses[name], e.para))
        return seen


# ───────────── 《萬字》覆蓋 ─────────────

def wanzi_paras():
    d = json.loads(WANZI.read_text(encoding="utf-8"))
    out = []
    for c in d["chapters"]:
        for s in c["sections"]:
            for i, p in enumerate(s["paras"], 1):
                out.append((f"{s['id']}.{i}", s["title"], p))
    return out


_ID = r"\d+\.\d+(?:\.\d+)?"


def _expand(a, b):
    pa, pb = a.split("."), b.split(".")
    if len(pa) == 3 and len(pb) == 3 and pa[:2] == pb[:2]:
        return [f"{pa[0]}.{pa[1]}.{k}" for k in range(int(pa[2]), int(pb[2]) + 1)]
    if len(pa) == 3 and len(pb) == 3:
        return [a, b]          # 跨節的範圍：只記兩端（由 coverage 擴展）
    return [a, b]


def citations():
    """全庫文件中引《俱舍萬字》的段號 → 引用它的文件與行。
    一行之中，第一個「《俱舍萬字》」之後的一切段號（如「2.3.1」「2.4.8–2.4.13」）都算；「1.3」一類節號另記。"""
    cited = {}
    idpat = re.compile(rf"({_ID})(?:\s*[–\-—~]\s*({_ID}))?")
    for d in SCAN:
        for p in sorted((ROOT / d).rglob("*")):
            if p.suffix not in (".kosa", ".md", ".tsv") or not p.is_file():
                continue
            for no, line in enumerate(p.read_text(encoding="utf-8").splitlines(), 1):
                k = line.find("《俱舍萬字》")
                if k < 0:
                    continue
                for m in idpat.finditer(line[k:]):
                    ids = _expand(m.group(1), m.group(2)) if m.group(2) else [m.group(1)]
                    for i in ids:
                        cited.setdefault(i, []).append(f"{p.relative_to(ROOT)}:{no}")
    return cited


def coverage(reg: Registry | None = None):
    paras = wanzi_paras()
    allid = [p[0] for p in paras]
    cited = citations()
    order = {k: n for n, k in enumerate(allid)}
    mm = {}
    for e in (reg.entries if reg else load_entries()):
        mm.setdefault(e.para, []).append(e.head)
    covered = {}
    for pid, sec, text in paras:
        how = []
        if pid in mm:
            how.append("名目")
        if pid in cited:
            how.append("引")
        covered[pid] = how
    sec_cited = {k for k in cited if k.count(".") == 1}
    return paras, covered, cited, sec_cited, order


def report(full=False):
    reg = Registry()
    paras, covered, cited, sec_cited, _ = coverage(reg)
    lines = []
    secs = {}
    for pid, title, text in paras:
        sid = pid.rsplit(".", 1)[0]
        secs.setdefault(sid, [title, 0, 0, []])
        secs[sid][1] += 1
        if covered[pid]:
            secs[sid][2] += 1
        else:
            secs[sid][3].append((pid, text))
    tot = sum(v[1] for v in secs.values())
    got = sum(v[2] for v in secs.values())
    lines.append(f"《俱舍萬字》{tot} 段，有著落（名目或庫中引用）{got} 段。")
    lines.append("")
    lines.append("節\t段數\t有著落\t節名")
    for sid, (title, n, k, _) in secs.items():
        mark = "（節引）" if sid in sec_cited else ""
        lines.append(f"{sid}\t{n}\t{k}\t{title}{mark}")
    names = reg.names()
    from collections import Counter
    c = Counter(st[0] for st, _ in names.values())
    lines.append("")
    lines.append(f"名目 {len(reg.entries)} 條，名 {len(names)} 個：" + "、".join(f"{k} {v}" for k, v in c.most_common()))
    ok = sum(1 for e in reg.entries if e.check == "定義相合")
    diff = [e for e in reg.entries if e.check.startswith("外延不同")]
    lines.append(f"頭與成員都有形式定義者，定義相合 {ok} 條，外延不同 {len(diff)} 條（僅憑本體的門；多由命題補足）。")
    for e in diff:
        lines.append(f"  {e.para} {e.head}：{e.check}")
    if full:
        lines.append("")
        lines.append("── 各名的地位 ──")
        for name, ((kind, layer), para) in names.items():
            lines.append(f"{para}\t{name}\t{kind}{'（' + layer + '）' if layer else ''}")
        lines.append("")
        lines.append("── 尚無著落的段 ──")
        for sid, (_, _, _, miss) in secs.items():
            for pid, text in miss:
                lines.append(f"{pid}\t{text[:60]}")
    return "\n".join(lines), reg


def check():
    """驗證用：名目能解析；「＝」所指的庫中之名必須存在。回傳錯誤數。"""
    bad = 0
    reg = Registry()
    for e in reg.entries:
        for wz, lib in e.members:
            if wz != lib and reg.status(lib)[0] == "名":
                bad += 1
                print(f"✗ 名目 {e.para} {e.head}：「{wz}＝{lib}」所指的「{lib}」不在庫中")
    names = reg.names()
    formal = sum(1 for st, _p in names.values() if st[0] not in ("名", "名目"))
    print(f"── 名目：{len(reg.entries)} 條，名 {len(names)} 個，其中有形式定義或為庫中之詞 {formal} 個")
    return bad
