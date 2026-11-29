"""把型層導出為 Lean 4（lean/Kosa/Xing.lean）。

  · 型層自用的門 → 歸納類型；本體的門沿用 Kosa.Lib 中的歸納類型。
  · 「型」→ 一個結構，各門一欄（Option，缺值為 none；「層次」可多值，用 List）；全部型列成幾個表。
  · 定義 → Bool 函數；關係 → 各生成條目的析取（閉世界：關係恰是條目之並）。
  · 定理：頌的數目（十二心生幾、從幾）、能緣識頌、三道題的答案，都是在這些表上的有限計算，
    用 decide +kernel 由 Lean 內核逐一算過（不用 native_decide，不引入額外公理）。
緣緣識要兩重量化，最貴；它先在一條引理中算一次（以型的編號列出），答案定理再改寫用它。
"""
from __future__ import annotations

from .xing import Layer, NONE, JIE, BU, SHIWU
from .lang import parse_class, free_vars

def g(s):
    return f"«{s}»"


LIB = "Kosa.Lib."
SHI_ER = [("欲界", "善"), ("欲界", "不善"), ("欲界", "有覆無記"), ("欲界", "無覆無記"),
          ("色界", "善"), ("色界", "有覆無記"), ("色界", "無覆無記"),
          ("無色界", "善"), ("無色界", "有覆無記"), ("無色界", "無覆無記")]
SHI_ER_N = ["欲界善心", "欲界不善心", "欲界有覆心", "欲界無覆心", "色界善心", "色界有覆心", "色界無覆心",
            "無色界善心", "無色界有覆心", "無色界無覆心", "學心", "無學心"]
TEN = ["貪", "瞋", "慢", "癡", "疑", "身見", "邊見", "邪見", "見取", "戒禁取"]
GUO = {"異熟果", "等流果", "士用果", "增上果", "離繫果", "同類因", "遍行因", "異熟因", "心王", "同地",
       "能作因", "俱有因", "相應因", "因緣", "等無間緣", "增上緣", "俱生士用", "無間士用", "不生士用",
       "世後於", "世不前", "世後", "異熟世", "等流世", "士用世", "增上世", "離繫世"}
FIVE = {"見苦所斷": "見苦", "見集所斷": "見集", "見滅所斷": "見滅", "見道所斷": "見道", "修所斷": "修"}


class XingLean:
    def __init__(self, L: Layer | None = None):
        self.L = L or Layer()
        L = self.L
        self.fields = []
        for t in L.types:
            for k, v in t.attrs.items():
                if v not in (None, NONE) and k not in self.fields:
                    self.fields.append(k)
        self.multi = {k for t in L.types for k, v in t.attrs.items() if isinstance(v, tuple)}
        self.local_dims = list(L.local.dims)
        self.groups = list(L.groups)
        self.defs_done = []
        self.defs_out = []
        self.out = []

    # ── 類型 ──
    def enum_name(self, dim):
        return g(f"{dim}值") if dim in self.local_dims else LIB + g(f"{dim}值")

    def field_type(self, dim):
        if dim in self.multi:
            return f"List {self.enum_name(dim)}"
        return f"Option {self.enum_name(dim)}"

    def lit(self, t):
        parts = [str(t.idx)]
        for k in self.fields:
            v = t.attrs.get(k)
            if k in self.multi:
                vs = v if isinstance(v, tuple) else ((v,) if v not in (None, NONE) else ())
                parts.append("[" + ", ".join(f".{g(x)}" for x in vs) + "]")
            elif v in (None, NONE):
                parts.append("none")
            else:
                parts.append(f"some .{g(v)}")
        return "⟨" + ", ".join(parts) + "⟩"

    # ── 類表達式、公式 → Bool ──
    def cls(self, ce, x):
        k = ce[0]
        if k == "名":
            n = ce[1]
            info = self.L.lex.kind[n]
            if info[0] == "值":
                dim = info[1]
                if dim not in self.fields:
                    return "false"
                if dim in self.multi:
                    return f"({x}.{g(dim)}.contains .{g(n)})"
                return f"({x}.{g(dim)} == some .{g(n)})"
            if info[0] == "定義":
                self.need_def(n)
                return f"({g(n)} {x})"
            if info[0] == "類別":
                return "true"
            raise ValueError(n)
        if k == "且":
            return "(" + " && ".join(self.cls(c, x) for c in ce[1]) + ")"
        if k == "或":
            return "(" + " || ".join(self.cls(c, x) for c in ce[1]) + ")"
        if k == "非":
            return f"(!{self.cls(ce[1], x)})"
        raise ValueError(ce)

    def need_def(self, n):
        if n in self.defs_done:
            return
        ce = parse_class(self.L.onto.defs[n], self.L.lex)
        body = self.cls(ce, "t")          # 先處理所依的定義
        if n not in self.defs_done:
            self.defs_done.append(n)
            self.defs_out.append(f"def {g(n)} (t : {g('型')}) : Bool := {body}")

    def _groups_of(self, ces):
        """有成員合於全部 ces 的型群。"""
        return {name for name in self.groups
                if any(all(self.L.member(ce, t.idx) for ce in ces) for t in self.L.types if t.group == name)}

    def param_groups(self, rel, pos, _stack=()):
        """關係 rel 第 pos 項（0 或 1）可能落在哪些型群：由各生成條目的寫法靜態算出（不依 Python 算得的外延）。
        一條條目中，該變元的一元類條件、它所在的其他關係，都限制它；各條目之並即是。"""
        key = (rel, pos)
        if not hasattr(self, "_pg"):
            self._pg = {}
        if key in self._pg:
            return self._pg[key]
        everything = set(self.groups)
        if key in _stack:
            return everything
        L = self.L
        for dim, seq, rels in L.orders:
            if rel in rels:
                out = {t.group for t in L.types if t.attrs.get(dim) in seq}
                self._pg[key] = out
                return out
        clauses = [r for r in L.rules if r.kind in ("生成", "定義") and r.head and r.head[0] == rel]
        out = set()
        for r in clauses:
            var = r.head[1 + pos]
            out |= self.var_groups(var, r.formula[2][1], _stack + (key,))
        self._pg[key] = out
        return out

    def var_groups(self, v, body, _stack=()):
        lits = self.L._lits(body)
        ces = [l[1] for l in lits if l[0] == "屬" and l[2] == v]
        grs = self._groups_of(ces) if ces else set(self.groups)
        for l in lits:
            if l[0] == "係":
                a, b = l[2]
                if a == v:
                    grs &= self.param_groups(l[1], 0, _stack)
                if b == v:
                    grs &= self.param_groups(l[1], 1, _stack)
        return grs

    def domain(self, v, body):
        """變元 v 的取值範圍：合於它的一元類條件、且能作它所在關係之該項的型群（按型群原來的次序）。"""
        grs = self.var_groups(v, body)
        if grs == set(self.groups):
            return g("全型")
        if not grs:
            return "([] : List «型»)"
        return "(" + " ++ ".join(g(f"{x}群") for x in self.groups if x in grs) + ")"

    def form(self, f):
        k = f[0]
        if k == "屬":
            return self.cls(f[1], f[2])
        if k == "係":
            return f"({g(f[1])} {f[2][0]} {f[2][1]})"
        if k == "同門":
            return f"({f[2]}.{g(f[1])} == {f[3]}.{g(f[1])})" if f[1] in self.fields else "true"
        if k == "同":
            return f"({f[1]}.{g('號')} == {f[2]}.{g('號')})"
        if k == "非":
            return f"(!{self.form(f[1])})"
        if k == "且":
            return "(" + " && ".join(self.form(x) for x in f[1]) + ")"
        if k == "或":
            return "(" + " || ".join(self.form(x) for x in f[1]) + ")"
        if k == "⇒":
            return f"(!{self.form(f[1])} || {self.form(f[2])})"
        if k == "⇔":
            return f"({self.form(f[1])} == {self.form(f[2])})"
        if k in ("有", "凡"):
            return self.quant(k, [v for v, _ in f[1]], f[2], free_vars(f))
        raise ValueError(k)

    def quant(self, k, vs, body, bound=frozenset()):
        """量化公式 → Bool。每個合取支放在它的變元全部綁定的最外一層（「有 x、y：甲(x) 且 乙(y)」→ x 層先篩甲），
        省去內層的重複計算：Lean 內核不記憶，這一步決定了證明的快慢。「凡」寫成「非有非」。"""
        if k == "凡":
            neg = ("且", self.L._lits(body[1]) + [("非", body[2])]) if body[0] == "⇒" else ("非", body)
            return f"(!{self.quant('有', vs, neg, bound)})"
        lits = self.L._lits(body)
        placed = set()

        def level(i, bnd):
            last = i == len(vs)
            here = [n for n, l in enumerate(lits) if n not in placed and (last or free_vars(l) <= bnd)]
            placed.update(here)
            parts = [self.form(lits[n]) for n in here]
            if last:
                return " && ".join(parts) or "true"
            v = vs[i]
            q = f"({self.domain(v, body)}.any (fun {v} => {level(i + 1, bnd | {v})}))"
            return " && ".join(parts + [q])
        return "(" + level(0, frozenset(bound)) + ")"

    # ── 生成 ──
    def build(self):
        L = self.L
        H = ["-- 本文件由 Kosa 自動生成（kosa/xing_lean.py），請勿手改。",
             "-- 型層：以「型」為元素的有限世界。關係是生成條目之並；定理是在型表上的有限計算，由 Lean 內核算過。",
             "", "import Kosa.Lib", "", "namespace Kosa.Xing", ""]
        for dn in self.local_dims:
            d = L.onto.dims[dn]
            H.append(f"/-- 型層之門：{dn}（{'、'.join(d.values)}） -/")
            H.append(f"inductive {g(dn + '值')} where")
            H.append("  | " + " | ".join(g(v) for v in d.values))
            H.append("  deriving DecidableEq, Repr")
            H.append("")
        H.append("/-- 十五部，加無漏。 -/")
        H.append("inductive «部» where")
        H.append("  | " + " | ".join(g(b.replace("・", "")) for b in SHIWU) + " | «無漏»")
        H.append("  deriving DecidableEq, Repr")
        H.append("")
        H.append("/-- 十二心。 -/")
        H.append("inductive «十二心值» where")
        H.append("  | " + " | ".join(g(n) for n in SHI_ER_N))
        H.append("  deriving DecidableEq, Repr")
        H.append("")
        H.append("/-- 十隨眠。 -/")
        H.append("inductive «十隨眠值» where")
        H.append("  | " + " | ".join(g(n) for n in TEN))
        H.append("  deriving DecidableEq, Repr")
        H.append("")
        H.append("/-- 一地之內的五部。 -/")
        H.append("inductive «五部值» where")
        H.append("  | " + " | ".join(g(n) for n in FIVE.values()))
        H.append("  deriving DecidableEq, Repr")
        H.append("")
        H.append("/-- 一個型：若干門的值。 -/")
        H.append("structure «型» where")
        H.append("  «號» : Nat")
        for k in self.fields:
            H.append(f"  {g(k)} : {self.field_type(k)}")
        H.append("  deriving DecidableEq, Repr")
        H.append("")
        for name in self.groups:
            ts = [t for t in L.types if t.group == name]
            H.append(f"/-- 型表：{name}（{len(ts)} 個型） -/")
            H.append(f"def {g(name + '群')} : List «型» := [")
            H.append(",\n".join("  " + self.lit(t) for t in ts))
            H.append("]")
            H.append("")
        H.append("def «全型» : List «型» := " + " ++ ".join(g(n + "群") for n in self.groups))
        H.append("")
        # 序
        for dim, seq, rels in L.orders:
            H.append(f"def «{dim}級» : Option {self.enum_name(dim)} → Nat")
            for k, v in enumerate(seq, 1):
                H.append(f"  | some .{g(v)} => {k}")
            H.append("  | _ => 0")
            up, nxt = (rels + [None, None])[:2]
            if up:
                H.append(f"def {g(up)} (a b : «型») : Bool := («{dim}級» b.{g(dim)} != 0) && Nat.blt («{dim}級» b.{g(dim)}) («{dim}級» a.{g(dim)})")
            if nxt:
                H.append(f"def {g(nxt)} (a b : «型») : Bool := («{dim}級» b.{g(dim)} != 0) && («{dim}級» a.{g(dim)} == «{dim}級» b.{g(dim)} + 1)")
            H.append("")
        self.out = []
        # 關係
        rels_order = []
        for r in L.rules:
            if r.kind in ("生成", "定義") and r.head[0] not in rels_order:
                rels_order.append(r.head[0])
        for rel in rels_order:
            clauses = [r for r in L.rules if r.kind in ("生成", "定義") and r.head[0] == rel]
            names = []
            for k, r in enumerate(clauses, 1):
                vs = [v for v, _ in r.formula[1]]
                _, a, b = r.head
                body = r.formula[2][1]
                rest = [v for v in vs if v not in (a, b)]
                expr = self.quant("有", rest, body, frozenset((a, b)))
                nm = g(f"{rel}・{k}")
                names.append(nm)
                self.out.append(f"/-- 【{r.sid}】{r.title} -/")
                self.out.append(f"def {nm} ({a} {b} : «型») : Bool := {expr}")
                self.out.append("")
            self.out.append(f"/-- 關係「{rel}」：{len(clauses)} 條生成條目之並（閉世界）。 -/")
            self.out.append(f"def {g(rel)} (a b : «型») : Bool := " + " || ".join(f"{n} a b" for n in names))
            self.out.append("")
        for rel in L.local.rels:
            if rel not in rels_order and not any(rel in o[2] for o in L.orders):
                self.out.append(f"/-- 關係「{rel}」：沒有生成條目（閉世界：空）。 -/")
                self.out.append(f"def {g(rel)} (_a _b : «型») : Bool := false")
                self.out.append("")
        body_rel = self.out
        self.out = []
        # 輔助
        aux = []
        aux.append("def «部之» (t : «型») : Option «部» :=")
        aux.append("  if t.«有漏無漏» == some .«無漏» then some .«無漏» else")
        aux.append("  match t.«界», t.«見諦», t.«斷非斷» with")
        for j in JIE:
            for b in BU:
                if b == "修所斷":
                    aux.append(f"  | some .{g(j)}, _, some .{g('修所斷')} => some .{g(j + b)}")
                else:
                    aux.append(f"  | some .{g(j)}, some .{g(b)}, _ => some .{g(j + b)}")
        aux.append("  | _, _, _ => none")
        aux.append("")
        aux.append("def «十二心之» (t : «型») : Option «十二心值» :=")
        aux.append("  if t.«法類» != some .«心» then none else")
        aux.append("  match t.«學無學», t.«界», t.«性» with")
        aux.append("  | some .«學法», _, _ => some .«學心»")
        aux.append("  | some .«無學法», _, _ => some .«無學心»")
        for (j, s), n in zip(SHI_ER, SHI_ER_N):
            aux.append(f"  | _, some .{g(j)}, some .{g(s)} => some .{g(n)}")
        aux.append("  | _, _, _ => none")
        aux.append("")
        aux.append("def «五部之» (t : «型») : Option «五部值» :=")
        aux.append("  match t.«見諦», t.«斷非斷» with")
        for b, s_ in FIVE.items():
            if b == "修所斷":
                aux.append(f"  | _, some .{g('修所斷')} => some .{g(s_)}")
            else:
                aux.append(f"  | some .{g(b)}, _ => some .{g(s_)}")
        aux.append("  | _, _ => none")
        aux.append("")
        aux.append("def «十隨眠之» (t : «型») : Option «十隨眠值» :=")
        aux.append("  match t.«心所自性», t.«見種» with")
        for n in ["貪", "瞋", "慢", "癡", "疑"]:
            aux.append(f"  | some .{g(n)}, _ => some .{g(n)}")
        for n in ["身見", "邊見", "邪見", "見取", "戒禁取"]:
            aux.append(f"  | _, some .{g(n)} => some .{g(n)}")
        aux.append("  | _, _ => none")
        aux.append("")
        aux.append("def «隨眠鍵» (t : «型») : Option («五部值» × «十隨眠值») :=")
        aux.append("  match «五部之» t, «十隨眠之» t with")
        aux.append("  | some a, some b => some (a, b)")
        aux.append("  | _, _ => none")
        aux.append("")
        aux.append("def «部集» (l : List «型») : List «部» := (l.filterMap «部之»).eraseDups")
        aux.append("def «同集» {α : Type} [BEq α] (a b : List α) : Bool := a.all (b.contains ·) && b.all (a.contains ·)")
        aux.append("def «取列» (l : List Nat) : List «型» := l.filterMap (fun i => «全型».find? (fun t => t.«號» == i))")
        aux.append("def «心域» : List «型» := " + self.domain("x", ("屬", ("名", "心"), "x"))[1:-1])
        aux.append("")
        # 定理
        th = []


        def bu_list(items):
            return "[" + ", ".join(f".{g(x.replace('・', ''))}" for x in items) + "]"

        th.append("/-! ## 一、頌的數目：十二心各生幾心、從幾心生 -/")
        th.append("")
        jie_all = "(«界層有漏心群» ++ «無漏心群»)"
        for r in L.rules:
            if r.kind != "計":
                continue
            x = r.extra
            cname = None
            ce = x["cls"]
            if ce[0] == "名":
                cname = ce[1]
            if x["rel"] is None:
                key = "(" + ", ".join(f"t.{g(k)}" for k in x["keys"]) + ")"
                th.append(f"/-- 【{r.sid}】{r.text} -/")
                th.append(f"theorem {g(r.sid)} : ((«全型».filter (fun t => {self.cls(ce, 't')})).map (fun t => {key})).eraseDups.length = {x['n']} := by decide +kernel")
                th.append("")
                continue
            self.need_def(cname)
            if x["dir"] == "自":
                sel = f"({jie_all}.filter (fun w => {jie_all}.any (fun u => {g(cname)} u && «等無間生» u w)))"
            else:
                sel = f"({jie_all}.filter (fun u => {jie_all}.any (fun w => {g(cname)} w && «等無間生» u w)))"
            nm = f"{r.sid}"
            th.append(f"/-- 【{r.sid}】{r.text} -/")
            th.append(f"theorem {g(nm)} : ({sel}.filterMap «十二心之»).eraseDups.length = {x['n']} := by decide +kernel")
            th.append("")
        th.append("/-! ## 二、能緣識頌：由所緣的基本規則推出 -/")
        th.append("")
        self.deferred = []
        for r in L.rules:
            if r.kind != "列":
                continue
            if L.rels_in(r.formula) & GUO:
                continue                          # 因果之型的檢驗，另在 XingGuo.lean
            if "緣緣" in L.rels_in(r.formula):
                self.deferred.append(r.sid)      # 含緣緣者太貴，改在題目一節用預先算好的緣緣識列證（見 questions）
                continue
            v = r.extra["var"]
            expr = self.form(r.formula)
            dom = self.domain(v, r.formula if r.formula[0] != "有" else r.formula[2])
            th.append(f"/-- 【{r.sid}】{r.title} -/")
            th.append(f"theorem {g(r.sid)} : «同集» («部集» ({dom}.filter (fun {v} => {expr}))) {bu_list(r.extra['expect'])} = true := by decide +kernel")
            th.append("")
        k2 = th.index("/-! ## 二、能緣識頌：由所緣的基本規則推出 -/")
        th_count, th_yuan = th[:k2], th[k2:]
        th_q = self.questions(bu_list)
        th_guo = self.guo()
        defs = ["/-! ## 定義（Bool） -/", ""] + self.defs_out + [""]
        base = "\n".join(H + defs + body_rel + aux + ["end Kosa.Xing", ""])

        def part(doc, body):
            return "\n".join(["-- 本文件由 Kosa 自動生成（kosa/xing_lean.py），請勿手改。", f"-- {doc}", "",
                              "import Kosa.Xing", "", "namespace Kosa.Xing", ""] + body + ["end Kosa.Xing", ""])
        return {"Xing.lean": base,
                "XingCount.lean": part("型層定理之一：頌的數目（十二心生幾、從幾；九十八隨眠）。", th_count),
                "XingYuan.lean": part("型層定理之二：能緣識頌，由所緣的基本規則推出。", th_yuan),
                "XingSanTi.lean": part("型層定理之三：十五部心三題（作者 2026-11 所出）。", th_q),
                "XingGuo.lean": part("型層定理之四：諸業以諸法為何果（《俱舍九題》第一題）。", th_guo)}

    def guo(self):
        """因果之型：計關係（頌的數目）、檢驗、列。每一個「計關係」寫成一串 Bool 的等式：哪幾果容、哪幾果不容。"""
        L = self.L
        th = ["/-! ## 諸業以諸法為何果：頌的數目，由六因、五果的條目推出 -/", ""]
        for r in L.rules:
            if r.kind == "計關係":
                x = r.extra
                exprs = [self.form(f) for _, f in x["forms"]]
                vals = ["true" if L.truth(f) else "false" for _, f in x["forms"]]
                th.append(f"/-- 【{r.sid}】{r.title}：{'、'.join(x['names'])}中，容者 {x['n']}。 -/")
                th.append(f"theorem {g(r.sid)} :")
                th.append("    [" + ",\n     ".join(exprs) + "]")
                th.append(f"    = [{', '.join(vals)}] := by decide +kernel")
                th.append("")
            elif r.kind == "檢驗" and L.rels_in(r.formula) & GUO:
                th.append(f"/-- 【{r.sid}】{r.title} -/")
                th.append(f"theorem {g(r.sid)} : {self.form(r.formula)} = true := by decide +kernel")
                th.append("")
            elif r.kind == "列" and L.rels_in(r.formula) & GUO:
                v = r.extra["var"]
                expr = self.form(r.formula)
                dom = self.domain(v, r.formula if r.formula[0] != "有" else r.formula[2])
                bl = "[" + ", ".join(f".{g(b.replace('・', ''))}" for b in r.extra["expect"]) + "]"
                th.append(f"/-- 【{r.sid}】{r.title} -/")
                th.append(f"theorem {g(r.sid)} : «同集» («部集» ({dom}.filter (fun {v} => {expr}))) {bl} = true := by decide +kernel")
                th.append("")
        return th

    def questions(self, bu_list):
        L = self.L
        th = []
        q1 = [("欲貪", "順下分結・欲貪"), ("瞋", "順下分結・瞋"), ("有身見", "順下分結・身見"), ("戒禁取", "順下分結・戒禁取"),
              ("疑", "順下分結・疑"), ("色貪", "順上分結・色貪"), ("無色貪", "順上分結・無色貪"),
              ("掉舉", "順上分結・掉舉"), ("慢", "順上分結・慢"), ("無明", "順上分結・癡")]
        th.append("/-! ## 三、第一題：十五部心中，五下分結、五上分結各容等無間生幾心？ -/")
        th.append("")
        th.append("/-- 與某結相應之心，其後容生的界層之心。 -/")
        th.append("def «結後心» (β : «型» → Bool) : List «型» := «界層有漏心群».filter (fun w =>")
        th.append("  («隨眠群» ++ «掉舉群»).any (fun x => β x && «地層有漏心群».any (fun y =>")
        th.append("    «相應» x y && «界層有漏心群».any (fun u => «同型» y u && «等無間生» u w))))")
        th.append("")
        for nm, cls in q1:
            ce = parse_class(cls, L.lex)
            ans = self._ans_q1(ce)
            th.append(f"/-- {nm}：容等無間生 {len(ans)} 心。 -/")
            th.append(f"theorem «第一題・{nm}» : «同集» («部集» («結後心» (fun t => {self.cls(ce, 't')}))) {bu_list(ans)} = true := by decide +kernel")
            th.append("")
        th.append("/-! ## 四、第二題：第三順上分結緣緣識是幾心，各容等無間生幾心？ -/")
        th.append("")
        self.need_def("第三順上分結")
        th.append("def «第三順上分結列» : List «型» := «掉舉群».filter «第三順上分結»")
        th.append("def «緣識列» : List «型» := «心域».filter (fun x => «第三順上分結列».any (fun z => «所緣» x z))")
        th.append("def «緣緣識列» : List «型» := «心域».filter (fun x => «第三順上分結列».any (fun z => «緣緣» x z))")
        th.append("")
        yuan = self._list(lambda i: any((i, z) in L.R["所緣"] for z in self._idx("第三順上分結")))
        yy = self._list(lambda i: any((i, z) in L.R["緣緣"] for z in self._idx("第三順上分結")))
        th.append(f"theorem «第二題・緣識» : «同集» («部集» «緣識列») {bu_list(self._bus(yuan))} = true := by decide +kernel")
        th.append("")
        th.append("/-- 緣緣識列：先算一次（以型的編號列出）。 -/")
        th.append(f"theorem «第二題・緣緣識列» : «緣緣識列» = «取列» {yy} := by decide +kernel")
        th.append("")
        th.append("/-- 【型・驗婆沙二】亦即此條：後四順上分結，緣緣識欲界三部、色無色四部。 -/")
        th.append(f"theorem «第二題・緣緣識» : «同集» («部集» «緣緣識列») {bu_list(self._bus(yy))} = true := by")
        th.append("  rw [«第二題・緣緣識列»]; decide +kernel")
        th.append("")
        th.append("/-- 一組心之後容生的界層之心。 -/")
        th.append("def «後心» (l : List «型») : List «型» := «界層有漏心群».filter (fun w =>")
        th.append("  l.any (fun x => «界層有漏心群».any (fun u => «同型» x u && «等無間生» u w)))")
        th.append("")
        for b in self._bus(yy):
            if b == "無漏":
                continue
            src = [i for i in yy if L.bu(i) == b]
            succ = set()
            for i in src:
                for u in L.fwd["同型"].get(i, ()):
                    for w in L.fwd["等無間生"].get(u, ()):
                        if L.types[w].group == "界層有漏心":
                            succ.add(L.bu(w))
            ans = [x for x in SHIWU if x in succ]
            bb = b.replace("・", "")
            th.append(f"/-- 緣緣識中的{bb}心，容等無間生 {len(ans)} 心。 -/")
            th.append(f"theorem «第二題・{bb}» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .{g(bb)})))) {bu_list(ans)} = true := by")
            th.append("  rw [«第二題・緣緣識列»]; decide +kernel")
            th.append("")
        th.append("/-! ## 五、第三題：哪些無尋無伺隨眠，於第三勝處緣緣識隨增？ -/")
        th.append("")
        th.append("def «勝處緣緣識列» : List «型» := «心域».filter (fun y => «第三勝處群».any (fun z => «緣緣» y z))")
        sc = self._list(lambda i: any((i, z) in L.R["緣緣"] for z in self._idx("第三勝處")))
        th.append(f"theorem «第三題・緣緣識列» : «勝處緣緣識列» = «取列» {sc} := by decide +kernel")
        th.append("")
        th.append("/-- 【型・驗婆沙四】其緣緣識：十六識中十識。 -/")
        th.append(f"theorem «型・驗婆沙四» : «同集» («部集» «勝處緣緣識列») {bu_list(self._bus(sc))} = true := by")
        th.append("  rw [«第三題・緣緣識列»]; decide +kernel")
        th.append("")
        inc = sorted({L.bu(t.idx) for t in L.types if t.group == "隨眠" and any((t.idx, y) in L.R["隨增"] for y in sc)} - {None},
                     key=lambda b: (SHIWU + ["無漏"]).index(b))
        th.append("/-- 【型・驗婆沙五】緣緣識，欲界三部、色界四部、無色界二部及遍行隨眠隨增。 -/")
        th.append(f"theorem «型・驗婆沙五» : «同集» («部集» («隨眠群».filter (fun x => «勝處緣緣識列».any (fun y => «隨增» x y)))) {bu_list(inc)} = true := by")
        th.append("  rw [«第三題・緣緣識列»]; decide +kernel")
        th.append("")
        th.append("/-- 【型・驗婆沙六】無色界見苦、見集所斷，唯遍行隨增。 -/")
        th.append("theorem «型・驗婆沙六» : («隨眠群».filter (fun x => «勝處緣緣識列».any (fun y => «隨增» x y) && x.«界» == some .«無色界» && (x.«見諦» == some .«見苦所斷» || x.«見諦» == some .«見集所斷»))).all (fun x => x.«隨眠所緣» == some .«遍行類») = true := by")
        th.append("  rw [«第三題・緣緣識列»]; decide +kernel")
        th.append("")
        th.append("def «隨增者» (l : List «型») (d : Option Kosa.Lib.«繫不繫值») : List («五部值» × «十隨眠值») :=")
        th.append("  ((«隨眠群».filter (fun x => «無尋無伺隨眠» x && x.«繫不繫» == d && l.any (fun y => «隨增» x y))).filterMap «隨眠鍵»).eraseDups")
        th.append("")
        self.need_def("無尋無伺隨眠")
        for d in ["第二靜慮繫", "第三靜慮繫", "第四靜慮繫", "空無邊處繫", "識無邊處繫", "無所有處繫", "非想非非想處繫"]:
            keys = []
            for t in L.types:
                if t.group != "隨眠" or t.attrs.get("繫不繫") != d:
                    continue
                if any((t.idx, y) in L.R["隨增"] for y in sc):
                    k = self._key(t)
                    if k and k not in keys:
                        keys.append(k)
            lit = "[" + ", ".join(f"(.{g(FIVE[p])}, .{g(k)})" for p, k in keys) + "]"
            th.append(f"/-- {d}：{len(keys)} 種隨眠於第三勝處緣緣識隨增。 -/")
            th.append(f"theorem «第三題・{d[:-1]}» : «同集» («隨增者» «勝處緣緣識列» (some .{g(d)})) {lit} = true := by")
            th.append("  rw [«第三題・緣緣識列»]; decide +kernel")
            th.append("")
        return th

    # ── Python 側的計算（與 Lean 定理的右邊一致） ──
    def _idx(self, cls_name):
        ce = parse_class(cls_name, self.L.lex)
        return [t.idx for t in self.L.types if self.L.member(ce, t.idx)]

    def _list(self, pred):
        dom = self._idx("心")
        return [i for i in dom if pred(i)]

    def _bus(self, idxs):
        got = {self.L.bu(i) for i in idxs} - {None}
        return [b for b in SHIWU + ["無漏"] if b in got]

    def _key(self, t):
        a = t.attrs
        p = a.get("見諦") if a.get("見諦") not in (None, NONE) else a.get("斷非斷")
        k = a.get("見種") if a.get("見種") not in (None, NONE, "非見") else a.get("心所自性")
        return (p, k) if p in FIVE and k in TEN else None

    def _ans_q1(self, ce):
        L = self.L
        succ = set()
        for t in L.types:
            if t.group not in ("隨眠", "掉舉") or not L.member(ce, t.idx):
                continue
            for y in L.fwd["相應"].get(t.idx, ()):
                for u in L.fwd["同型"].get(y, ()):
                    for w in L.fwd["等無間生"].get(u, ()):
                        if L.types[w].group == "界層有漏心":
                            succ.add(L.bu(w))
        return [x for x in SHIWU if x in succ]
