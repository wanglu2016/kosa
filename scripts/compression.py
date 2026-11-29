"""壓縮的實證：論書中一組陳述（頌的數目、長行的列舉、題網的格），由型層的哪幾條規則推出；每條規則拿掉，哪些陳述跟著錯。

三組：五果（《俱舍論》卷 17 五果諸頌）、十二心無間（卷 7 十二心相生頌）、九十八隨眠（隨眠品）。
結果寫入 案例/壓縮/消融.json，由網站的「壓縮」頁讀取。運行約十分鐘：
    python3 scripts/compression.py
每次消融只重建該組要用的關係（Layer 的 only 參數），所以比全量重建快得多。
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from kosa.xing import Layer, run_type_bank  # noqa: E402

OUT = ROOT / "案例" / "壓縮" / "消融.json"

GUO_CHECK_PREFIX = ("型・五果", "型・善等", "型・三世", "型・諸地", "型・學等", "型・見斷等", "型・驗等流")
GUO_RULE_PREFIX = ("型・因", "型・果", "型・緣因緣", "型・緣等無間", "型・緣增上", "型・士用", "型・世", "型・心王", "型・同地",
                   "型・無間", "型・續")
GROUPS = {
    "五果": dict(checks=lambda sid: sid.startswith(GUO_CHECK_PREFIX), bank="九題一・型.kosa",
               rules=lambda r: r.sid.startswith(GUO_RULE_PREFIX), groups=("有漏品", "無漏品", "擇滅型", "世")),
    "十二心": dict(checks=lambda sid: sid.startswith("型・計") and not sid.startswith("型・計九十八"), bank="九題三・型.kosa",
                rules=lambda r: r.sid.startswith(("型・無間", "型・續")), groups=("界層有漏心",)),
    "九十八隨眠": dict(checks=lambda sid: sid.startswith(("型・計九十八", "型・驗九十八")), bank=None,
                  rules=lambda r: False, groups=("隨眠",)),
}


def rels_of(L, r):
    if r.kind == "計":
        return {r.extra["rel"]} if r.extra.get("rel") else set()
    if r.kind == "計關係":
        out = set()
        for _, f in r.extra["forms"]:
            out |= L.rels_in(f)
        return out
    return L.rels_in(r.formula)


def run_group(name, g, L0):
    rules = [r for r in L0.rules if r.kind in ("生成", "定義") and g["rules"](r)]
    excl = [f"{gn}：{x}" for gn in g["groups"] for x in L0.groups[gn]["exclusions"]]
    crules = [r for r in L0.rules if r.kind in ("檢驗", "計", "列", "計關係") and g["checks"](r.sid)]
    csids = {r.sid for r in crules}
    need = set()
    for r in crules:
        need |= rels_of(L0, r)
    if g["bank"]:
        _, _, cells = run_type_bank(ROOT / "題庫" / g["bank"], L0)
        for c in cells:
            need |= L0.rels_in(c.formula)

    def evaluate(without):
        L = Layer(without=[without] if without else [], only=need)
        chk = {r.sid: L.run_check(r)[0] for r in L.rules if r.sid in csids}
        cells = {}
        if g["bank"]:
            _, _, cs = run_type_bank(ROOT / "題庫" / g["bank"], L)
            cells = {c.sid: c.value for c in cs}
        return chk, cells

    t0 = time.time()
    base_chk, base_cells = evaluate(None)
    abl = {}
    for it in [r.sid for r in rules] + excl:
        chk, cells = evaluate(it)
        abl[it] = dict(checks=[s for s in base_chk if chk.get(s) != base_chk[s]],
                       cells=sum(1 for s, v in cells.items() if v != base_cells.get(s)))
    print(f"{name}：{len(rules)} 條規則、{len(excl)} 條排除，{time.time() - t0:.0f} 秒", flush=True)
    return dict(rules=[r.sid for r in rules], exclusions=excl, checks=[r.sid for r in crules],
                check_titles={r.sid: r.title for r in crules},
                rule_titles={r.sid: r.title for r in rules}, rule_kinds={r.sid: r.kind for r in rules},
                rule_verses={r.sid: r.meta.get("頌", "") for r in rules},
                type_count=sum(L0.groups[gn]["count"] for gn in g["groups"]),
                base_ok=all(base_chk.values()), cells=len(base_cells), relations=sorted(need), ablation=abl)


def main():
    L0 = Layer()
    result = {"生成時間": time.strftime("%Y-%m-%d %H:%M"), "組": {}}
    for name, g in GROUPS.items():
        result["組"][name] = run_group(name, g, L0)
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(result, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"寫入 {OUT}")


if __name__ == "__main__":
    main()
