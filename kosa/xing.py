"""型層：以「型」為元素的有限世界。

命題庫（剎那法層）的元素是一個一個的法，求解器在至多幾個法的世界裡找模型。論書的許多表格——
十二心無間、能緣識、隨增、九十八隨眠——說的卻是「型」與「型」之間容不容：某一種心之後容不容生某一種心。
這類「容」若寫成剎那法層的存在命題，每一格都要一條，而且存在命題不能組合（有甲、有乙，推不出有既甲且乙者）。

型層的做法：
  · 元素是型，即若干門值的組合，由 型/型.kosa 的「積」生成，按「除」刪去不可能的組合（閉包原則：未刪者皆容有）；
  · 關係（等無間生、所緣、隨增……）由 型/規則.kosa 的生成條目給出：關係的外延是全部條目之並（閉世界）；
  · 題網的每一格，是在這個有限世界中求值的一條公式：真即「容」「成立」，假即「不容」「不成立」。
沒有「未決」：世界是確定的。代價是：結論依賴閉世界——條目沒給的就算不容——所以生成條目必須照論書寫全。

求值用一個小型的回溯求解器：先用一元條件篩出各變元的候選型，再沿關係的索引擴展。
"""
from __future__ import annotations

import re
from collections import defaultdict
from dataclasses import dataclass, field
from pathlib import Path

from .kb import Ontology, Module, read_blocks, split_names
from .lang import KosaSyntaxError, parse_statement, parse_class, free_vars
from .evaluate import class_holds_attrs

ROOT = Path(__file__).resolve().parent.parent
XDIR = ROOT / "型"
NONE = "—"

# 「列〔十五部〕」所用的劃分
JIE = ("欲界", "色界", "無色界")
BU = ("見苦所斷", "見集所斷", "見滅所斷", "見道所斷", "修所斷")
SHIWU = [f"{j}・{b}" for j in JIE for b in BU]


def _freeze(x):
    if isinstance(x, (list, tuple)):
        return tuple(_freeze(y) for y in x)
    return x


def _vals(a):
    if a is None or a == NONE:
        return frozenset()
    return frozenset(a) if isinstance(a, tuple) else frozenset([a])


@dataclass
class Typ:
    idx: int
    group: str
    attrs: dict
    label: str


@dataclass
class Rule:
    sid: str
    text: str
    formula: tuple
    meta: dict
    kind: str                  # 生成 / 定義 / 檢驗 / 計 / 列 / 計關係
    head: tuple = ()           # 生成、定義：(關係, 變元, 變元)
    extra: dict = field(default_factory=dict)

    @property
    def title(self):
        return self.meta.get("標題", self.text)


class Layer:
    def __init__(self, root: Path = ROOT, without=(), only=None):
        """without：要拿掉的條目編號（生成條目），或「型名：除的那一行」（型的排除規則）。用於消融。
        only：只建這些關係（及其所依的關係）；None 為全部。消融時用來省時間。"""
        self.root = root
        self.without = set(without)
        self.only = set(only) if only is not None else None
        onto = Ontology.load(root / "本體")
        loc = Ontology.load(root / "型")
        for k in ("dims", "defs", "def_notes", "rels", "aliases"):
            getattr(onto, k).update(getattr(loc, k))
        self.local = loc
        self.onto = onto
        self.lex = onto.lexicon()
        self.types: list[Typ] = []
        self.groups: dict = {}
        self.rules: list[Rule] = []
        self.orders = []
        self._mem = {}
        self._load_types(root / "型" / "型.kosa")
        self._load_rules(root / "型" / "規則.kosa")
        self.R = defaultdict(set)          # 關係 → {(i, j)}
        self.fwd = defaultdict(lambda: defaultdict(set))
        self.rev = defaultdict(lambda: defaultdict(set))
        self.prov = {}                     # (關係, i, j) → (條目, 見證 env)
        self._build()

    # ───────────── 型 ─────────────
    def _product(self, stub, factors):
        onto = self.onto
        out = [({}, [])]
        dims = []
        for f in factors:
            if f in onto.dims:
                d = onto.dims[f]
                dims.append(f)
                new = []
                for partial, chosen in out:
                    appl = stub._applies_partial(d.applies, partial) if d.applies else True
                    for v in (d.values if appl else [NONE]):
                        if v in d.value_applies and not stub._applies_partial(d.value_applies[v], partial):
                            continue
                        q = dict(partial)
                        q[f] = v
                        new.append((q, chosen + [v]))
                out = new
            else:
                info = self.lex.kind.get(f)
                if not info or info[0] not in ("值", "定義"):
                    raise KosaSyntaxError(f"型的因子「{f}」既不是門、門值，也不是定義")
                atoms = stub._expand_values(f)
                new = []
                for partial, chosen in out:
                    for v in atoms:
                        cl = stub._value_closure(v)
                        if any(partial.get(k, v2) != v2 for k, v2 in cl.items()):
                            continue
                        q = dict(partial)
                        q.update(cl)
                        new.append((q, chosen + [v]))
                        for dn in cl:
                            if dn not in dims:
                                dims.append(dn)
                out = new
        for q, _ in out:
            for dn in dims:
                q.setdefault(dn, NONE)
        return out

    def _load_types(self, path):
        stub = Module(path=path, onto=self.onto)
        stub.lex = self.lex
        for head, kv, no in read_blocks(path):
            m = re.match(r"型\s+(\S+?)：(.+)$", head)
            if not m:
                raise KosaSyntaxError(f"{path.name}:{no} 無法解析：{head}")
            name, factors = m.group(1), [x.strip() for x in m.group(2).split("×")]
            fixed = defaultdict(list)
            for item in split_names(kv.get("定", "").replace("\n", "、")):
                a, b = item.split("＝")
                fixed[a.strip()].append(b.strip())
            lets = []
            for line in [x for x in kv.get("令", "").split("\n") if x.strip()]:
                mm = re.match(r"(\S+?)＝(\S+?)：(.+)$", line.strip())
                if not mm:
                    raise KosaSyntaxError(f"{path.name}:{no} 「令」寫法應是「門＝值：類」：{line}")
                lets.append((mm.group(1), mm.group(2), parse_class(mm.group(3), self.lex)))
            excl = [(line.strip(), parse_class(line.strip(), self.lex))
                    for line in kv.get("除", "").split("\n")
                    if line.strip() and f"{name}：{line.strip()}" not in self.without]
            kept = []
            for attrs, chosen in self._product(stub, factors):
                for a, vs in fixed.items():
                    attrs[a] = vs[0] if len(vs) == 1 else tuple(vs)
                for a, v, ce in lets:
                    if class_holds_attrs(ce, attrs, self.onto, self.lex, set()):
                        attrs[a] = v
                if any(class_holds_attrs(ce, attrs, self.onto, self.lex, set()) for _, ce in excl):
                    continue
                label = "・".join(c for c in chosen if c != NONE)
                kept.append((attrs, label))
            self.groups[name] = dict(factors=factors, meta=kv, line=no, exclusions=[t for t, _ in excl],
                                     count=len(kept), start=len(self.types))
            for attrs, label in kept:
                self.types.append(Typ(len(self.types), name, attrs, f"{name}〔{label}〕"))

    # ───────────── 規則 ─────────────
    def _load_rules(self, path):
        for head, kv, no in read_blocks(path):
            if head.startswith("序"):
                m = re.match(r"序\s+(\S+?)：(.+)$", head)
                self.orders.append((m.group(1), split_names(m.group(2)), split_names(kv.get("生成", ""))))
                continue
            m = re.match(r"【(.+?)】(.+)$", head)
            if not m:
                raise KosaSyntaxError(f"{path.name}:{no} 無法解析：{head}")
            sid, text = m.group(1), m.group(2).strip()
            grp = kv.get("組", "")
            try:
                if text.startswith("計〔"):
                    mm = re.match(r"計〔(.+?)〕(\S+?)\s*(自|至)\s*(\S+?)：(\d+)$", text)
                    m0 = re.match(r"計〔(.+?)〕(\S+?)：(\d+)$", text)
                    if not mm and m0:
                        self.rules.append(Rule(sid, text, (), kv, "計", extra=dict(
                            keys=split_names(m0.group(1)), rel=None, dir=None,
                            cls=parse_class(m0.group(2), self.lex), n=int(m0.group(3)))))
                        continue
                    if not mm:
                        raise KosaSyntaxError("「計」寫法應是「計〔門、門〕關係 自（或至）類：數」")
                    self.rules.append(Rule(sid, text, (), kv, "計", extra=dict(
                        keys=split_names(mm.group(1)), rel=mm.group(2), dir=mm.group(3),
                        cls=parse_class(mm.group(4), self.lex), n=int(mm.group(5)))))
                    continue
                if text.startswith("計關係〔"):
                    self.rules.append(self._parse_count_rel(sid, text, kv))
                    continue
                if text.startswith("列〔"):
                    mm = re.match(r"列〔(.+?)〕(\w+)：(.+)：([^：]+)$", text)
                    if not mm:
                        raise KosaSyntaxError("「列」寫法應是「列〔十五部〕x：公式：部、部……」")
                    f, _ = parse_statement(mm.group(3), self.lex, "法")
                    self.rules.append(Rule(sid, text, f, kv, "列", extra=dict(
                        var=mm.group(2), expect=split_names(mm.group(4)))))
                    continue
                f, _ = parse_statement(text, self.lex, "法")
            except KosaSyntaxError as e:
                raise KosaSyntaxError(f"{path.name}:{no}【{sid}】{e}") from None
            if grp == "檢驗":
                self.rules.append(Rule(sid, text, f, kv, "檢驗"))
                continue
            if not (f[0] == "凡" and f[2][0] == "⇒" and f[2][2][0] == "係"):
                raise KosaSyntaxError(f"{path.name}:{no}【{sid}】生成條目應寫作「凡 …：條件 ⇒ 關係(x，y)」")
            _, rel, (a, b) = f[2][2]
            self.rules.append(Rule(sid, text, f, kv, "定義" if grp == "定義" else "生成", head=(rel, a, b)))

    def _parse_count_rel(self, sid, text, kv):
        """「計關係〔R、R……〕x、y：公式：數」：所列關係中，有幾個使「有 x、y：公式 且 R(x，y)」為真。
        公式中若有「＊」，則不另加 R(x，y)，而把「＊」逐一換成所列之名（如「＊果」「＊世」）。"""
        m = re.match(r"計關係〔(.+?)〕(.+?)：(.+)：(\d+)$", text)
        if not m:
            raise KosaSyntaxError("「計關係」寫法應是「計關係〔關係、關係〕x、y：公式：數」")
        names, vs, body, n = split_names(m.group(1)), split_names(m.group(2)), m.group(3), int(m.group(4))
        if len(vs) < 2:
            raise KosaSyntaxError("「計關係」至少要兩個變元（業 x，法 y）")
        forms = []
        for nm in names:
            src = body.replace("＊", nm) if "＊" in body else f"（{body}）且 {nm}({vs[0]}，{vs[1]})"
            f, _ = parse_statement(f"有 {'、'.join(vs)}：{src}", self.lex, "法")
            forms.append((nm, f))
        return Rule(sid, text, (), kv, "計關係", extra=dict(names=names, forms=forms, n=n))

    def query(self, text):
        """命令行「型判定」：一條公式、「計關係〔…〕」或「列〔十五部〕…」，在型的世界中求值，回傳說明文字。
        計關係、列可以不寫末尾的「：數」「：部、部…」，只看求得的結果。"""
        text = text.strip()
        lines = []
        if text.startswith(("計關係〔", "列〔", "計〔")):
            probe = text
            if text.startswith("計關係〔") and not re.search(r"：\d+$", text):
                probe = text + "：0"
            if text.startswith("列〔"):
                tail = split_names(text.rsplit("：", 1)[-1])
                if not tail or not all(b in SHIWU + ["無漏"] for b in tail):
                    probe = text + "：—"
            if text.startswith("計〔") and not re.search(r"：\d+$", text):
                probe = text + "：0"
            if probe.startswith("計關係〔"):
                r = self._parse_count_rel("問", probe, {})
            elif probe.startswith("列〔"):
                mm = re.match(r"列〔(.+?)〕(\w+)：(.+)：([^：]+)$", probe)
                f, _ = parse_statement(mm.group(3), self.lex, "法")
                r = Rule("問", probe, f, {}, "列", extra=dict(var=mm.group(2), expect=split_names(mm.group(4))))
            else:
                mm = re.match(r"計〔(.+?)〕(\S+?)\s*(自|至)\s*(\S+?)：(\d+)$", probe)
                m0 = re.match(r"計〔(.+?)〕(\S+?)：(\d+)$", probe)
                if mm:
                    r = Rule("問", probe, (), {}, "計", extra=dict(keys=split_names(mm.group(1)), rel=mm.group(2), dir=mm.group(3),
                                                                cls=parse_class(mm.group(4), self.lex), n=int(mm.group(5))))
                else:
                    r = Rule("問", probe, (), {}, "計", extra=dict(keys=split_names(m0.group(1)), rel=None, dir=None,
                                                                cls=parse_class(m0.group(2), self.lex), n=int(m0.group(3))))
            ok, note = self.run_check(r)
            lines.append(note)
            if probe != text:
                return "\n".join(lines)
            lines.append("與所寫之數相合。" if ok else "與所寫之數不合。")
            return "\n".join(lines)
        f, _ = parse_statement(text, self.lex, "法")
        val = self.truth(f)
        if f[0] == "有":
            if val:
                env = self.witness(f)
                lines.append("容（有）。一個見證：")
                for v, i in env.items():
                    lines.append(f"  {v}＝{self.types[i].label}")
                sup = self.support(f, env)
                if sup:
                    lines.append("所用的生成條目：")
                    for sid in sup:
                        r = self.rule(sid)
                        v = r.meta.get("頌", "")
                        lines.append(f"  【{sid}】{r.title}" + (f"　頌「{v}」" if v else ""))
            else:
                rels = sorted(self.rels_in(f))
                lines.append("不容（無）。" + ("閉世界：所涉關係 " + "、".join(rels) + " 的生成條目都沒有給出這樣的型。" if rels else "沒有合於這些條件的型。"))
        elif f[0] == "凡":
            if val:
                lines.append("成立：型的世界中沒有反例。")
            else:
                cx = self.counterexample(f)
                lines.append("不成立。反例：" + "，".join(f"{v}＝{self.types[i].label}" for v, i in cx.items()))
        else:
            lines.append("真。" if val else "假。")
        return "\n".join(lines)

    def rule(self, sid):
        for r in self.rules:
            if r.sid == sid:
                return r
        raise KeyError(sid)

    # ───────────── 求值 ─────────────
    def member(self, ce, i):
        key = (_freeze(ce), i)
        if key not in self._mem:
            self._mem[key] = class_holds_attrs(ce, self.types[i].attrs, self.onto, self.lex, set())
        return self._mem[key]

    def _add(self, rel, i, j, why=None):
        if (i, j) in self.R[rel]:
            return False
        self.R[rel].add((i, j))
        self.fwd[rel][i].add(j)
        self.rev[rel][j].add(i)
        if why:
            self.prov[(rel, i, j)] = why
        return True

    def _build(self):
        for dim, seq, rels in self.orders:
            pos = {v: k for k, v in enumerate(seq)}
            idx = [(t.idx, pos[t.attrs.get(dim)]) for t in self.types if t.attrs.get(dim) in pos]
            up, nxt = (rels + [None, None])[:2]
            for i, pi in idx:
                for j, pj in idx:
                    if up and pi > pj:
                        self._add(up, i, j, ("序", {}))
                    if nxt and pj == pi - 1:
                        self._add(nxt, i, j, ("序", {}))
        gens = [r for r in self.rules if r.kind in ("生成", "定義") and r.sid not in self.without]
        if self.only is not None:
            keep = set(self.closure_rules(self.only))
            gens = [r for r in gens if r.sid in keep]
        changed = True
        while changed:
            changed = False
            for r in gens:
                vs = [v for v, _ in r.formula[1]]
                rel, a, b = r.head
                for env in self.solve(vs, r.formula[2][1], {}):
                    if self._add(rel, env[a], env[b], (r.sid, dict(env))):
                        changed = True

    def _lits(self, f):
        if f[0] == "且":
            out = []
            for g in f[1]:
                out += self._lits(g)
            return out
        return [f]

    def solve(self, vs, body, env):
        """變元 vs 的一切賦值（擴展 env），使 body 為真。"""
        lits = self._lits(body)
        fv = [free_vars(l) for l in lits]
        dom = {}
        for v in vs:
            ces = [l[1] for l in lits if l[0] == "屬" and l[2] == v]
            dom[v] = [t.idx for t in self.types if all(self.member(ce, t.idx) for ce in ces)]
        rels = [l for l in lits if l[0] == "係"]
        env = dict(env)
        # 不含本次變元的條件（包括閉公式），先查一次
        if not all(self.ev(l, env) for l, f in zip(lits, fv) if f <= set(env) and not (f & set(vs))):
            return

        def cands(v):
            best = None
            for _, rel, (a, b) in rels:
                if a == v and b in env:
                    s = self.rev[rel].get(env[b], set())
                elif b == v and a in env:
                    s = self.fwd[rel].get(env[a], set())
                else:
                    continue
                best = s if best is None or len(s) < len(best) else best
            if best is None:
                return dom[v]
            return [i for i in dom[v] if i in best] if len(best) > len(dom[v]) else \
                sorted(i for i in best if i in set(dom[v]))

        def rec():
            todo = [v for v in vs if v not in env]
            if not todo:
                yield dict(env)
                return
            v = min(todo, key=lambda u: len(cands(u)))
            for c in cands(v):
                env[v] = c
                ok = True
                for l, f in zip(lits, fv):
                    if v in f and f <= set(env) and not self.ev(l, env):
                        ok = False
                        break
                if ok:
                    yield from rec()
                del env[v]
        yield from rec()

    def ev(self, f, env):
        k = f[0]
        if k == "屬":
            return self.member(f[1], env[f[2]])
        if k == "係":
            return (env[f[2][0]], env[f[2][1]]) in self.R[f[1]]
        if k == "同門":
            return _vals(self.types[env[f[2]]].attrs.get(f[1])) == _vals(self.types[env[f[3]]].attrs.get(f[1]))
        if k == "同":
            return env[f[1]] == env[f[2]]
        if k == "非":
            return not self.ev(f[1], env)
        if k == "且":
            return all(self.ev(g, env) for g in f[1])
        if k == "或":
            return any(self.ev(g, env) for g in f[1])
        if k == "⇒":
            return (not self.ev(f[1], env)) or self.ev(f[2], env)
        if k == "⇔":
            return self.ev(f[1], env) == self.ev(f[2], env)
        if k == "有":
            return next(self.solve([v for v, _ in f[1]], f[2], env), None) is not None
        if k == "凡":
            body = f[2]
            neg = ("且", [body[1], ("非", body[2])]) if body[0] == "⇒" else ("非", body)
            return next(self.solve([v for v, _ in f[1]], neg, env), None) is None
        if k == "真":
            return True
        raise ValueError(f"型層不支持的公式：{k}")

    def witness(self, f):
        """存在命題的一個見證賦值；不成立時回傳 None。"""
        if f[0] != "有":
            return None
        return next(self.solve([v for v, _ in f[1]], f[2], {}), None)

    def counterexample(self, f):
        if f[0] != "凡":
            return None
        body = f[2]
        neg = ("且", [body[1], ("非", body[2])]) if body[0] == "⇒" else ("非", body)
        return next(self.solve([v for v, _ in f[1]], neg, {}), None)

    def truth(self, f):
        return self.ev(f, {})

    # ───────────── 依據 ─────────────
    def support(self, f, env):
        """一個見證賦值用到了哪些生成條目（遞歸展開定義條目）。"""
        out = []

        def tup(rel, i, j):
            why = self.prov.get((rel, i, j))
            if not why or why[0] == "序":
                return
            sid, wenv = why
            if sid not in out:
                out.append(sid)
            r = self.rule(sid)
            for l in self._lits(r.formula[2][1]):
                walk(l, wenv)

        def walk(g, e):
            if g[0] == "係":
                a, b = g[2]
                if a in e and b in e and (e[a], e[b]) in self.R[g[1]]:
                    tup(g[1], e[a], e[b])
            elif g[0] in ("且",):
                for h in g[1]:
                    walk(h, e)
        walk(f[2] if f[0] in ("有", "凡") else f, env)
        return out

    def rules_of(self, rel):
        return [r.sid for r in self.rules if r.kind in ("生成", "定義") and r.head and r.head[0] == rel]

    def rels_in(self, f):
        k = f[0]
        if k == "係":
            return {f[1]}
        if k in ("凡", "有"):
            return self.rels_in(f[2])
        if k in ("且", "或"):
            s = set()
            for g in f[1]:
                s |= self.rels_in(g)
            return s
        if k == "非":
            return self.rels_in(f[1])
        if k in ("⇒", "⇔"):
            return self.rels_in(f[1]) | self.rels_in(f[2])
        return set()

    def closure_rules(self, rels):
        """關係所依的全部條目（含它的生成條目所用到的關係的條目）。"""
        seen, out, todo = set(), [], list(rels)
        while todo:
            rel = todo.pop()
            if rel in seen:
                continue
            seen.add(rel)
            for sid in self.rules_of(rel):
                out.append(sid)
                todo += list(self.rels_in(self.rule(sid).formula[2][1]))
        return out

    # ───────────── 檢驗 ─────────────
    def bu(self, i):
        a = self.types[i].attrs
        if a.get("有漏無漏") == "無漏":
            return "無漏"
        j = a.get("界")
        b = a.get("見諦") if a.get("見諦") not in (None, NONE) else a.get("斷非斷")
        return f"{j}・{b}" if j in JIE and b in BU else None

    def run_check(self, r):
        """回傳 (通過與否, 說明)。"""
        if r.kind == "檢驗":
            ok = self.truth(r.formula)
            note = ""
            if not ok and r.formula[0] == "凡":
                cx = self.counterexample(r.formula)
                note = "反例：" + "，".join(f"{v}＝{self.types[i].label}" for v, i in cx.items())
            return ok, note
        if r.kind == "計":
            x = r.extra
            src = [t.idx for t in self.types if self.member(x["cls"], t.idx)]
            got = set()
            if x["rel"] is None:
                for i in src:
                    got.add(tuple(self.types[i].attrs.get(k, NONE) for k in x["keys"]))
                src = []
            for i in src:
                nb = self.fwd[x["rel"]].get(i, set()) if x["dir"] == "自" else self.rev[x["rel"]].get(i, set())
                for j in nb:
                    got.add(tuple(self.types[j].attrs.get(k, NONE) for k in x["keys"]))
            names = sorted("・".join(v for v in key if v != NONE) for key in got)
            return len(got) == x["n"], f"得 {len(got)}：" + "、".join(names)
        if r.kind == "計關係":
            x = r.extra
            got = [nm for nm, f in x["forms"] if self.truth(f)]
            return len(got) == x["n"], f"得 {len(got)}：" + ("、".join(got) or "無")
        if r.kind == "列":
            x = r.extra
            v = x["var"]
            got = set()
            for t in self.types:
                if self.ev(r.formula, {v: t.idx}):
                    b = self.bu(t.idx)
                    if b:
                        got.add(b)
            order = SHIWU + ["無漏"]
            got_l = [b for b in order if b in got]
            exp = set(x["expect"])
            return got == exp, "得：" + "、".join(got_l)
        raise ValueError(r.kind)

    def checks(self):
        return [(r, *self.run_check(r)) for r in self.rules if r.kind in ("檢驗", "計", "列", "計關係")]


# ───────────── 題庫 ─────────────
YES = {"有", "可能", "成立"}
NO = {"無", "不可能", "不成立"}


def is_type_bank(path: Path):
    return any(l.strip() == "層 型" for l in path.read_text(encoding="utf-8").splitlines()[:20])


@dataclass
class Cell:
    sid: str
    text: str
    formula: tuple
    meta: dict
    value: bool = None
    support: list = field(default_factory=list)

    @property
    def expected(self):
        return self.meta.get("答", "")

    @property
    def match(self):
        if self.expected in YES:
            return "一致" if self.value else "相違"
        if self.expected in NO:
            return "一致" if not self.value else "相違"
        return ""


def run_type_bank(path: Path, L: Layer | None = None):
    L = L or Layer()
    title, cells = "", []
    for head, kv, no in read_blocks(path):
        if head.startswith("題庫"):
            title = head[2:].strip()
            continue
        if head.startswith("層"):
            continue
        m = re.match(r"【(.+?)】(.+)$", head)
        if not m:
            raise KosaSyntaxError(f"{path.name}:{no} 無法解析：{head}")
        try:
            f, _ = parse_statement(m.group(2), L.lex, "法")
        except KosaSyntaxError as e:
            raise KosaSyntaxError(f"{path.name}:{no}【{m.group(1)}】{e}") from None
        c = Cell(m.group(1), m.group(2), f, kv)
        c.value = L.truth(f)
        if c.value and f[0] == "有":
            c.support = L.support(f, L.witness(f))
        else:
            c.support = ["閉世界：" + "、".join(sorted(L.rels_in(f)))]
        cells.append(c)
    return title, L, cells


def type_banks():
    return [p for p in sorted((ROOT / "題庫").glob("*.kosa")) if is_type_bank(p)]


def ablation(bank: Path, L: Layer | None = None):
    """逐條拿掉生成條目與型的排除規則，看題網的哪些格、哪些檢驗變了。
    回傳 {條目: [變了的格或檢驗]}。這是型層的「依」：一格的結論依賴哪些條目。"""
    L = L or Layer()
    _, _, base = run_type_bank(bank, L)
    want = {c.sid: c.value for c in base}
    chk = {r.sid: ok for r, ok, _ in L.checks()}
    items = [r.sid for r in L.rules if r.kind == "生成"]
    for name, gr in L.groups.items():
        items += [f"{name}：{x}" for x in gr["exclusions"]]
    out = {}
    for it in items:
        L2 = Layer(without=[it])
        _, _, cells = run_type_bank(bank, L2)
        changed = [c.sid for c in cells if c.value != want[c.sid]]
        changed += [r.sid for r, ok, _ in L2.checks() if ok != chk[r.sid]]
        out[it] = changed
    return out
