"""生成網站（報告/ 目錄下的多個頁面）。

頁面按用途分：首頁（離最終目標多遠）、使用指南、題庫、型層、命題庫、概念、證明、案例、壓縮、路線圖、附錄。
內容盡量從庫中當場算出；文字說明取自倉庫中的 Markdown 文件（使用指南.md、案例/、skill 的待辦）。
"""
from __future__ import annotations

import html
import json
import re
import time
from collections import Counter
from pathlib import Path

from . import VERSION
from .md import render as md, slug

ROOT = Path(__file__).resolve().parent.parent
E = html.escape

NAV = [("index.html", "首頁"), ("guide.html", "使用指南"), ("questions.html", "題庫"), ("types.html", "型層"),
       ("library.html", "命題庫"), ("concepts.html", "概念"), ("proofs.html", "證明"), ("cases.html", "案例"),
       ("compression.html", "壓縮"), ("roadmap.html", "路線圖"), ("archive.html", "附錄")]

SITE_CSS = """
nav.site{display:flex;gap:4px 16px;flex-wrap:wrap;align-items:baseline;padding:10px max(5vw,16px);border-bottom:1px solid var(--rule);background:var(--bg);font-size:15.5px}
nav.site .brand{font-weight:700;margin-right:10px;text-decoration:none;border:0}
nav.site a{color:var(--ink);text-decoration:none;border-bottom:2px solid transparent;padding:2px 0}
nav.site a:hover{border-color:var(--rule)}nav.site a.on{border-color:var(--ink);font-weight:700}
@media(min-width:900px){nav.site{position:sticky;top:0;z-index:6}}
.kicker{font-size:14px;color:var(--mute);letter-spacing:.04em;margin:0}
.cards{display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:14px;margin:18px 0}
.card{border:1px solid var(--rule);padding:16px 18px;background:var(--bg);display:flex;flex-direction:column;gap:6px}
.card h3{margin:0;font-size:19px}.card p{margin:0;font-size:15px}.card .big{font-size:30px;font-weight:700;line-height:1.1;color:var(--blue);font-variant-numeric:tabular-nums}
.card a.more{margin-top:auto;font-size:14.5px}
.goal{display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:0;border:1px solid var(--rule);margin:18px 0}
.goal>div{padding:16px 18px;border-right:1px solid var(--rule);border-bottom:1px solid var(--rule);margin:0 -1px -1px 0}
.goal h3{margin:0 0 6px}.goal ul{margin:8px 0 0;padding-left:1.1em;font-size:15px}
.bar{height:8px;background:var(--panel);border:1px solid var(--rule);margin:6px 0 2px}.bar i{display:block;height:100%;background:var(--blue)}
.st{font-weight:700;white-space:nowrap}.st.完成{color:var(--blue)}.st.部分{color:#8a6d1f}.st.未做{color:var(--mute)}
.toc-in{display:flex;flex-wrap:wrap;gap:4px 14px;font-size:14.5px;margin:10px 0 20px;padding:8px 12px;background:var(--panel);border:1px solid var(--rule)}
.toc-in a{color:var(--ink)}
table.mx2{width:auto;font-size:14px}table.mx2 th,table.mx2 td{border:1px solid var(--rule);padding:4px 8px;text-align:center}
table.mx2 td.y{background:var(--blueBg)}table.mx2 td.bad{background:var(--redBg)}
table.grid12{width:auto;font-size:12.5px}table.grid12 th,table.grid12 td{border:1px solid var(--rule);padding:2px 4px;text-align:center;min-width:1.8em}
table.grid12 td.y{background:var(--blue);color:var(--bg)}table.grid12 td.bad{background:var(--red);color:var(--bg)}
table.grid12 thead th{writing-mode:vertical-rl;font-weight:400;padding:4px 2px}
.ex{border:1px solid var(--rule);background:var(--panel);padding:12px 14px;margin:10px 0}.ex pre{margin:6px 0;background:var(--bg)}
.ex .q{font-weight:700}
.copy{float:right;font-size:14px;padding:4px 10px;border:1px solid var(--ink);background:var(--bg);color:var(--ink);cursor:pointer}
.plain p{max-width:38em}
.heat{border-collapse:collapse;font-size:12px;width:auto}.heat td,.heat th{border:1px solid var(--rule);padding:0;width:13px;height:15px}
.heat th{font-weight:400;text-align:left;padding:0 6px;white-space:nowrap;width:auto;height:auto;font-size:13px}
.heat td.x{background:var(--red)}.heat td.o{background:var(--bg)}
.flowc{display:grid;grid-template-columns:1fr auto 1fr;gap:10px;align-items:center;margin:14px 0}
.flowc .side{border:1px solid var(--rule);padding:12px 14px;background:var(--bg)}.flowc .arr{font-size:28px;color:var(--mute)}
@media(max-width:700px){.flowc{grid-template-columns:1fr}.flowc .arr{transform:rotate(90deg);justify-self:center}}
"""


def page(fname, title, body, deck="", kicker=""):
    from .report import CSS, STACK_JS
    links = "".join(f'<a href="{f}"{" class=on" if f == fname else ""}>{E(t)}</a>' for f, t in NAV)
    font = '<link rel="stylesheet" href="assets/fonts/fonts.css">'
    return f"""<!DOCTYPE html>
<html lang="zh-Hant"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>{E(title)} · Kosa v{VERSION}</title>
<meta name="description" content="Kosa：說一切有部阿毘達磨形式化庫。把有部公認的概念與命題寫成機器能檢驗的形式：判定、證明、逆推施設。">
<meta property="og:title" content="Kosa：說一切有部阿毘達磨形式化庫">
<meta property="og:image" content="https://wanglu2016.github.io/kosa/assets/og.png">
<link rel="icon" href="assets/favicon.svg" type="image/svg+xml">{font}
<style>{CSS}{SITE_CSS}</style>{STACK_JS}</head><body>
<nav class="site"><a class="brand" href="index.html">Kosa v{VERSION}</a>{links}</nav>
<header class="band top"><div class="wrap">
<p class="kicker">{E(kicker or "Kosa · 說一切有部阿毘達磨形式化庫")}</p>
<h1>{E(title)}</h1>
{f'<p class="deck">{deck}</p>' if deck else ''}
</div></header>
<main class="band"><div class="wrap">
{body}
</div></main>
<footer class="band"><div class="wrap">Kosa v{VERSION}。命題取自王路《俱舍九題》《俱舍萬字》及〈怎樣推導出一個毘曇命題？〉，版權歸作者；論書原文取自 CBETA（非商業使用）。本站由 <code>python3 -m kosa 報告</code> 生成，生成時間 {time.strftime('%Y-%m-%d %H:%M')}。<a href="https://github.com/wanglu2016/kosa">倉庫</a></div></footer>
</body></html>"""


# ───────────── 資料 ─────────────

def collect():
    from .demos import module_one, module_two, module_three, module_four, module_five, module_six, verses, load_library
    from .structure import analyze
    from .judge import run_bank, all_banks
    from .xing import run_type_bank, type_banks
    from .mingmu import Registry, coverage
    from .report import lean_axioms
    D = {}
    t0 = time.time()
    D["lib"] = lib = load_library()
    D["S"] = analyze(lib, worlds=False)
    D["t_struct"] = time.time() - t0
    t0 = time.time()
    D["banks"] = [run_bank(p) for p in all_banks()]
    D["t_bank"] = time.time() - t0
    D["R1"], D["R2"], D["R3"] = module_one(), module_two(), module_three()
    D["R4"] = module_four()
    D["R4"]["lean_axioms"] = lean_axioms()
    D["R5"], D["R6"] = module_five(), module_six()
    V = verses()
    D["lib_checks"] = V.check_module(lib)
    onto = D["R1"]["module"].onto
    D["verse_groups"] = [("命題庫", D["lib_checks"]), ("本體", V.check_ontology(onto)),
                         ("模組一", D["R1"]["verse_checks"]), ("模組二", D["R2"]["verse_checks"]), ("模組三", D["R3"]["verse_checks"])]
    t0 = time.time()
    D["reg"] = reg = Registry()
    D["L"] = L = reg.L
    D["xchecks"] = L.checks()
    D["tbanks"] = [(p, *run_type_bank(p, L)) for p in type_banks()]
    D["t_xing"] = time.time() - t0
    D["cov"] = coverage(reg)
    D["lean"] = lean_counts()
    p = ROOT / "案例" / "壓縮" / "消融.json"
    D["comp"] = json.loads(p.read_text(encoding="utf-8")) if p.exists() else None
    D["jiuti"] = read_tsv(ROOT / "案例" / "九題進度.tsv")
    return D


def read_tsv(p):
    rows = [l.split("\t") for l in p.read_text(encoding="utf-8").splitlines() if l and not l.startswith("#")]
    head = rows[0]
    return [dict(zip(head, r + [""] * (len(head) - len(r)))) for r in rows[1:]]


def lean_counts():
    d = ROOT / "lean" / "Kosa"
    out = {}
    for p in sorted(d.glob("*.lean")):
        n = len(re.findall(r"^theorem ", p.read_text(encoding="utf-8"), flags=re.M))
        if n:
            out[p.stem] = n
    return out


def bank_totals(D):
    inst = Counter()
    for m, J, out, groups in D["banks"]:
        inst.update(x.match for x in out)
    typ = Counter()
    for _, title, _, cells in D["tbanks"]:
        typ.update(c.match for c in cells)
    return inst, typ


# ───────────── 首頁 ─────────────

def home(D):
    S, reg, L = D["S"], D["reg"], D["L"]
    sc = S.counts
    inst, typ = bank_totals(D)
    paras, covered, *_ = D["cov"]
    ncov = sum(1 for p in paras if covered[p[0]])
    names = reg.names()
    nformal = sum(1 for st, _ in names.values() if st[0] not in ("名", "名目"))
    xok = sum(1 for _, ok, _ in D["xchecks"] if ok)
    nx = len(D["xchecks"])
    lc = D["lean"]
    nxing = sum(v for k, v in lc.items() if k.startswith("Xing"))
    nproof = sum(v for k, v in lc.items() if k.startswith("Proof"))
    comp = D["comp"]
    comp_line = ""
    if comp:
        g = comp["組"]["五果"]
        comp_line = f"<li>五果諸頌 {len([c for c in g['checks'] if not c.startswith('型・驗')])} 個數目、題網 {g['cells']} 格，由型層的因果規則推出（<a href='compression.html'>壓縮報告</a>）</li>"

    def bar(a, b):
        return f"<div class='bar'><i style='width:{100 * a / max(b, 1):.0f}%'></i></div>"

    goal = f"""
<div class="goal">
<div><h3>一、表達</h3><p>庫裡有足夠的概念和讀法，一條有部的命題能寫成機器可判的形式，而且寫法與論書的意思一致。</p>
<ul><li>《俱舍萬字》{len(paras)} 段中 {ncov} 段在庫中有著落{bar(ncov, len(paras))}</li>
<li>名目 {len(reg.entries)} 條、{len(names)} 個名，其中 {nformal} 個有形式定義{bar(nformal, len(names))}</li>
<li>命題庫 {sc['命題條目']} 條；型層 {len(L.types)} 個型、{sum(1 for r in L.rules if r.kind in ('生成', '定義'))} 條規則</li></ul>
<p><a href="concepts.html">看概念與覆蓋 →</a></p></div>
<div><h3>二、判定</h3><p>寫出來之後，對不對由機器決定，並附理由、附證明；不由寫的人決定。</p>
<ul><li>題庫：剎那法層 {inst['一致']} 格一致、{inst['未決']} 格未決、{inst['相違']} 格相違；型層 {typ['一致']} 格一致、{typ['相違']} 格相違</li>
<li>型層的檢驗（頌的數目、論中的句子）{xok}/{nx} 條通過</li>
<li>Lean 定理：型層 {nxing} 條（自動導出），命題庫推導 {nproof} 條</li></ul>
<p><a href="questions.html">看題庫 →</a></p></div>
<div><h3>三、壓縮（逆推施設）</h3><p>用盡量少的施設，推出盡量多的論書陳述。既回答「施設有哪些」，又檢驗庫寫沒寫對。</p>
<ul><li>命題庫：施設 {sc['施設']} 條（其中核心 {sc['其中核心']} 條）、推出 {sc['推出']} 條，由機器計算</li>{comp_line}</ul>
<p><a href="compression.html">看壓縮報告 →</a></p></div>
</div>"""
    rows = []
    for r in D["jiuti"]:
        rows.append(f"<tr><td class='k'>{E(r['題'])}</td><td>{E(r['題目'])}<br><span class='note'>頁 {E(r['書頁'])}</span></td><td><span class='st {E(r['狀態'])}'>{E(r['狀態'])}</span></td><td>{E(r['已做'])}</td><td class='note'>{E(r['未做'])}</td></tr>")
    jiuti = f"""<h2 id="jiuti">《俱舍九題》各題的進度</h2>
<p>《俱舍九題》九道題覆蓋阿毘達磨的各個方面，是本庫的主要試金石：一題能被庫完整回答、而且答案與書一致，說明這一方面的背景已在庫中。</p>
<div class="scroll"><table class="stack"><thead><tr><th>題</th><th>題目</th><th>狀態</th><th>已做</th><th>未做</th></tr></thead><tbody>{''.join(rows)}</tbody></table></div>
<p class="note">進度記在倉庫的 <code>案例/九題進度.tsv</code>。</p>"""
    examples = """<h2 id="use">它能做甚麼：三個例子</h2>
<div class="cards">
<div class="card"><h3>判定一條命題</h3><pre>python3 -m kosa 判定 "邪見業道 唯 見所斷"</pre><p><b>證成</b>，並列出恰好需要的前提：邪見是五見之一、五見是染污、修所斷隨眠離見、染污非無漏……少一條就推不出。</p></div>
<div class="card"><h3>問一道表格題</h3><pre>python3 -m kosa 型判定 "計關係〔異熟果、等流果、士用果、增上果、離繫果〕x、y：業(x) 且 善(x) 且 不善(y)"</pre><p>得 2：<b>士用果、增上果</b>——即頌「初有四二三」的「二」。</p></div>
<div class="card"><h3>問書上沒有的題</h3><pre>python3 -m kosa 型判定 "有 u、v、w：界層(u) 且 界層(v) 且 界層(w) 且 色界有覆心(u) 且 等無間生(u，v) 且 等無間生(v，w) 且 學心(w)"</pre><p><b>容</b>：色界有覆心先生色界善心，再生學心；附所用的規則與頌。</p></div>
</div>
<p><a class="btn" href="guide.html">使用指南：從零學會用它 →</a><a class="btn" href="cases.html">看案例 →</a></p>"""
    changes = """<h2 id="changes">最近的版本</h2>
<ul>
<li><b>v0.9</b>　網站改版（按用途分頁）；使用指南；壓縮報告；命令 <code>型判定</code>（在型層問任意一道題）。</li>
<li><b>v0.8</b>　《俱舍萬字》概念入庫（名目與覆蓋檢查）；因果之型（六因、四緣、五果）；《俱舍九題》前三題；論書原文 39 部入庫。</li>
<li><b>v0.7</b>　型層：以「型」為元素的有限世界，回答論書表格一類「容不容」的題；十五部心三題。</li>
<li><b>v0.6 以前</b>　命題庫、三值判定、施設與推出的計算、Lean 證明、三道題案例。</li>
</ul>"""
    intro = """<p>說一切有部的阿毘達磨，是一套極其嚴密的分類與推理體系：七十五法、十五部、十二心相生、六因五果……論書用頌和長行把它寫下來，頌裡常常就是數目（「十七七八四」「初有四二三」）。Kosa 把這套體系寫成機器能檢驗的形式：每條命題有出處，每一步推理由求解器檢驗、由 Lean 證明；論書中的數目和列舉，要由庫中的規則推出來。</p>
<p><b>最終目標</b>：建成一個像數學界的 Mathlib 那樣的基礎設施——任何一條有部公認的阿毘達磨命題，它的背景都已在庫中，可以寫成嚴格的命題，交給機器檢驗；並由此逆推出阿毘達磨的基礎施設有多少、是哪些。下面三欄是這個目標的三個部分，以及現在做到哪裡。</p>"""
    body = intro + goal + jiuti + examples + changes
    return page("index.html", "說一切有部阿毘達磨形式化庫", body,
                deck="把有部公認的概念與命題寫成機器能檢驗的形式：判定一條命題對不對、為甚麼對，用 Lean 證明，並逆推論書的基礎施設。",
                kicker=f"Kosa v{VERSION} · 依《俱舍論》《俱舍九題》《俱舍萬字》")


# ───────────── 題庫 ─────────────

FRUITS = ["異熟", "等流", "士用", "增上", "離繫"]


def _fruit_table(cells, prefix, rows, cols, rlabel="業", clabel="法"):
    idx = {c.sid: c for c in cells}
    head = "".join(f"<th>以{E(b)}{clabel}</th>" for b in cols)
    body = []
    for a in rows:
        tds = []
        for b in cols:
            got, bad = [], False
            for f in FRUITS:
                c = idx.get(f"{prefix}{a}於{b}·{f}")
                if not c:
                    continue
                if c.value:
                    got.append(f)
                bad |= c.match == "相違"
            cls = "bad" if bad else ("y" if got else "")
            tds.append(f"<td class='{cls}'>{len(got)}<br><span class='note'>{E('、'.join(got) or '—')}</span></td>")
        body.append(f"<tr><th>{E(a)}{rlabel}</th>{''.join(tds)}</tr>")
    return f"<div class='scroll'><table class='mx2'><thead><tr><th></th>{head}</tr></thead><tbody>{''.join(body)}</tbody></table></div>"


def _list_table(cells, prefix, names):
    idx = {c.sid: c for c in cells}
    rows = []
    for nm in names:
        got = [f for f in FRUITS if idx.get(f"{prefix}{nm}·{f}") and idx[f"{prefix}{nm}·{f}"].value]
        bad = any(idx.get(f"{prefix}{nm}·{f}") and idx[f"{prefix}{nm}·{f}"].match == "相違" for f in FRUITS)
        rows.append(f"<tr><th>{E(nm)}</th><td class='{'bad' if bad else 'y'}'>{len(got)}：{E('、'.join(got) or '—')}</td></tr>")
    return f"<table class='mx2'><tbody>{''.join(rows)}</tbody></table>"


def questions(D):
    from .report import section_bank
    inst, typ = bank_totals(D)
    rows = []
    for m, J, out, groups in D["banks"]:
        c = Counter(x.match for x in out)
        rows.append(f"<tr><td>{E(m.title)}</td><td>命題庫</td><td class='num'>{len(out)}</td><td class='num ok'>{c['一致']}</td><td class='num'>{c['未決']}</td><td class='num bad'>{c['相違']}</td></tr>")
    for p, title, _, cells in D["tbanks"]:
        c = Counter(x.match for x in cells)
        rows.append(f"<tr><td>{E(title)}</td><td>型層</td><td class='num'>{len(cells)}</td><td class='num ok'>{c['一致']}</td><td class='num'>—</td><td class='num bad'>{c['相違']}</td></tr>")
    summary = f"""<p>題庫是庫的試金石：一道題拆成一格一格的原子問題（「善業容以不善法為等流果否」），每格寫上書中的答案，引擎只用庫作答，逐格比對。<b>一致</b>是答對；<b>未決</b>是庫答不出（命題庫缺存在命題，是下一步要補的地方）；<b>相違</b>是庫的答案與書相反——必須查明是庫錯還是讀法錯，一出現 GitHub 的檢驗就標紅。</p>
<p>有兩層：命題庫（剎那法層）回答「凡……」「有……」；型層回答「容不容」「幾果」「哪幾部」這類表格題，結果確定、沒有未決。怎樣選，見<a href="guide.html#{slug('六、兩層怎樣選')}">使用指南</a>。</p>
<div class="scroll"><table class="stack"><thead><tr><th>題庫</th><th>層</th><th class="num">格</th><th class="num">一致</th><th class="num">未決</th><th class="num">相違</th></tr></thead><tbody>{''.join(rows)}</tbody></table></div>"""
    parts = [summary]
    tb = {title: cells for p, title, _, cells in D["tbanks"]}
    j1 = next((c for t, c in tb.items() if t.startswith("九題・第一題")), None)
    if j1:
        parts.append(f"""<h2 id="j1">《俱舍九題》第一題：諸業以諸法為何果（型層）</h2>
<p>每格是「甲業以乙法為哪些果」：數字是果的個數，下面是哪幾果。答案取自《俱舍論》卷 17 長行，引擎由六因、五果的規則逐格算出，全部一致者塗藍，相違者塗紅。</p>
<h3>例題1.1　善等於善等，初有四二三，中有二三四，後二三三果</h3>
{_fruit_table(j1, '1.1·', ['善', '不善', '無記'], ['善', '不善', '無記'])}
<h3>例題1.2　過於三各四，現於未亦爾，現於現二果，未於未果三</h3>
{_fruit_table(j1, '1.2·', ['過去', '現在', '未來'], ['過去', '現在', '未來'])}
<h3>例題1.3　同地有四果，異地二或三</h3>
{_list_table(j1, '1.3·', ['同地', '有漏異地', '無漏異地'])}
<h3>例題1.4　學於三各三，無學一三二，非學非無學，有二二五果</h3>
{_fruit_table(j1, '1.4·', ['學', '無學', '非學非無學'], ['學', '無學', '非學非無學'])}
<h3>例題1.5　見所斷業等，一一各於三，初有三四一，中二四三果，後有一二四</h3>
{_fruit_table(j1, '1.5·', ['見所斷', '修所斷', '非所斷'], ['見所斷', '修所斷', '非所斷'])}
<h3>諸業各有幾果　斷道有漏業，具足有五果；無漏業有四……</h3>
{_list_table(j1, '1.0·', ['斷道有漏', '斷道無漏', '餘有漏善惡', '餘無漏無記'])}""")
    j3 = next((c for t, c in tb.items() if t.startswith("九題・第三題")), None)
    if j3:
        names = ["欲界善", "欲界不善", "欲界有覆", "欲界無覆", "色界善", "色界有覆", "色界無覆", "無色界善", "無色界有覆", "無色界無覆", "學", "無學"]
        idx = {c.sid: c for c in j3}
        head = "".join(f"<th>{E(n)}</th>" for n in names)
        body = []
        for a in names:
            tds = []
            for b in names:
                c = idx.get(f"3·{a}生{b}")
                cls = "bad" if c and c.match == "相違" else ("y" if c and c.value else "")
                tds.append(f"<td class='{cls}'>{'●' if c and c.value else ''}</td>")
            n = sum(1 for b in names if idx.get(f'3·{a}生{b}') and idx[f'3·{a}生{b}'].value)
            body.append(f"<tr><th>{E(a)}</th>{''.join(tds)}<td>{n}</td></tr>")
        parts.append(f"""<h2 id="j3">《俱舍九題》第三題：十二心無間相生（型層）</h2>
<p>行是前心，列是後心；● 是容無間相生。答案取自《俱舍九題》頁 64–75 逐格的講解，引擎由十二心無間的規則算出。末列是「生幾心」，與頌「欲界善生九……學從四生五，餘從五生四」相合。</p>
<div class="scroll"><table class="grid12"><thead><tr><th></th>{head}<th>生</th></tr></thead><tbody>{''.join(body)}</tbody></table></div>""")
    s15 = next((c for t, c in tb.items() if t.startswith("十五部心三題")), None)
    if s15:
        c = Counter(x.match for x in s15)
        parts.append(f"""<h2 id="s15">十五部心三題（型層）</h2>
<p>作者出的三道題：五下分結、五上分結各容等無間生幾心；第三順上分結緣緣識是幾心；哪些無尋無伺隨眠於第三勝處緣緣識隨增。{len(s15)} 格，一致 {c['一致']}、相違 {c['相違']}。解答與形式化說明見<a href="case-shiwu.html">案例頁</a>。</p>""")
    parts.append('<h2 id="inst">命題庫的題庫</h2>' + section_bank(D["banks"]).replace("<h2 id=\"bank\">", "<h3 id=\"bank\">").replace("</h2>", "</h3>", 1))
    return page("questions.html", "題庫：庫能回答的題", "\n".join(parts),
                deck=f"剎那法層 {inst['一致']} 格一致、{inst['未決']} 格未決；型層 {typ['一致']} 格一致；兩層都沒有相違則全綠。")


# ───────────── 型層 ─────────────

def types_page(D):
    L = D["L"]
    rows = []
    for name, g in L.groups.items():
        rows.append(f"<tr><td class='k'>{E(name)}</td><td class='num'>{g['count']}</td><td>{E('×'.join(g['factors']))}</td><td class='num'>{len(g['exclusions'])}</td><td class='note'>{E(g['meta'].get('說明', ''))}</td></tr>")
    groups = f"""<h2 id="groups">型：{len(L.types)} 個</h2>
<p>一個型是若干門值的組合（如「欲界・見苦所斷・不善・遍行品之思」）。一組型由「積」生成，再按「除」刪去不可能的組合；凡未刪者都容有。每條「除」都要有論據。</p>
<div class="scroll"><table class="stack"><thead><tr><th>型群</th><th class="num">型數</th><th>因子</th><th class="num">除</th><th>說明</th></tr></thead><tbody>{''.join(rows)}</tbody></table></div>"""
    by = {}
    for r in L.rules:
        if r.kind in ("生成", "定義"):
            by.setdefault(r.head[0], []).append(r)
    rr = []
    for rel, rs in by.items():
        for k, r in enumerate(rs):
            v = r.meta.get("頌", "") or r.meta.get("出處", "") or r.meta.get("依據", "")
            t = f"<td rowspan='{len(rs)}' class='k'>{E(rel)}</td>" if k == 0 else ""
            rr.append(f"<tr>{t}<td class='k'>{E(r.sid)}</td><td>{E(r.title)}<br><code>{E(r.text)}</code></td><td class='note'>{E(v)}</td><td>{'施設' if r.kind == '生成' else '定義'}</td></tr>")
    rules = f"""<h2 id="rules">規則：{sum(len(v) for v in by.values())} 條</h2>
<p>關係的外延恰是它的規則所給出的（閉世界）。「施設」是論書說的容不容；「定義」只是把別的關係組合起來。規則全文在倉庫 <code>型/規則.kosa</code>。</p>
<details><summary>按關係列出全部規則</summary><div class="scroll"><table class="stack"><thead><tr><th>關係</th><th>編號</th><th>條目</th><th>頌或出處</th><th>類</th></tr></thead><tbody>{''.join(rr)}</tbody></table></div></details>"""
    cr = []
    for r, ok, note in D["xchecks"]:
        v = r.meta.get("頌", "") or r.meta.get("出處", "")
        cr.append(f"<tr><td class='k'>{E(r.sid)}</td><td>{E(r.title)}</td><td class='note'>{E(v)}</td><td class='{'ok' if ok else 'bad'}'>{'✓' if ok else '✗'} {E(note)}</td></tr>")
    nok = sum(1 for _, ok, _ in D["xchecks"] if ok)
    checks = f"""<h2 id="checks">檢驗：{nok}/{len(D['xchecks'])} 條通過</h2>
<p>頌的數目（「欲界善生九」「十七七八四」「初有四二三」）、頌的列舉（能緣識頌）、《發智》《婆沙》《俱舍》長行的句子，寫成檢驗而不寫成前提：它們必須由上面的規則推出來。規則若寫錯，這裡就會有 ✗。</p>
<div class="scroll"><table class="stack"><thead><tr><th>編號</th><th>檢驗</th><th>頌或出處</th><th>結果</th></tr></thead><tbody>{''.join(cr)}</tbody></table></div>"""
    intro = """<p>論書的許多問題問的是「型」與「型」之間容不容：某一種心之後容不容生某一種心，某一類業容不容以某一類法為某果，某一種識緣不緣某一種法。這類問題寫成命題庫的存在命題，每格一條，而且存在命題不能組合；所以另立型層：元素是型，關係由規則生成，每一格在有限世界中求值，結果確定。型層的定理由 Lean 內核逐一算過（<a href="proofs.html">證明</a>）。</p>
<p>自己問一道題：<code>python3 -m kosa 型判定 "公式"</code>（<a href="guide.html#""" + slug("五、例二：問一道表格題（型層）") + """">使用指南·例二</a>）。</p>"""
    return page("types.html", "型層：論書的表格", intro + groups + rules + checks,
                deck=f"{len(L.types)} 個型、{sum(len(v) for v in by.values())} 條規則；{len(D['xchecks'])} 條頌與長行的檢驗由規則推出。")


# ───────────── 命題庫 ─────────────

def library_page(D):
    from .report import section_lib, section_structure, section_m4, section_m5, section_m6
    S = D["S"]
    body = section_lib(D["lib"], S, D["lib_checks"]) + section_structure(D["lib"], S)
    body += '<h2 id="trees" style="border-top-width:6px">推導案例：從結論拆到施設</h2><p>下面三個例子從一條結論出發，問它依賴甚麼，一路拆到不再由庫中其餘條目推出的論點。</p>'
    body += section_m5(D["R5"], S) + section_m6(D["R6"], S) + section_m4(D["R4"], S)
    sc = S.counts
    return page("library.html", "命題庫：每一條命題，以及它是施設還是推出", body,
                deck=f"{sc['命題條目']} 條命題、{sc['本體結構條目']} 條本體結構條目；施設 {sc['施設']} 條、推出 {sc['推出']} 條，由機器計算。")


# ───────────── 概念 ─────────────

def concepts_page(D):
    reg, L = D["reg"], D["L"]
    paras, covered, cited, sec_cited, _ = D["cov"]
    secs = {}
    for pid, title, text in paras:
        sid = pid.rsplit(".", 1)[0]
        s = secs.setdefault(sid, [title, 0, 0, []])
        s[1] += 1
        if covered[pid]:
            s[2] += 1
        else:
            s[3].append((pid, text))
    srows = "".join(f"<tr><td class='k'>{E(k)}</td><td>{E(v[0])}</td><td class='num'>{v[2]}/{v[1]}</td><td><div class='bar'><i style='width:{100 * v[2] / v[1]:.0f}%'></i></div></td></tr>" for k, v in secs.items())
    miss = "".join(f"<tr><td class='k'>{E(pid)}</td><td class='note'>{E(text)}</td></tr>" for v in secs.values() for pid, text in v[3])
    ent = []
    for e in reg.entries:
        chips = []
        for wz, lib in e.members:
            st = e.statuses[lib][0]
            cls = "blue" if st not in ("名", "名目") else ""
            label = wz if wz == lib else f"{wz}＝{lib}"
            chips.append(f"<span class='chip {cls}' title='{E(st)}'>{E(label)}</span>")
        hst = e.statuses[e.head][0]
        ent.append(f"<tr><td class='k'>{E(e.para)}</td><td><span class='chip {'blue' if hst not in ('名', '名目') else ''}'>{E(e.head)}</span></td><td>{''.join(chips)}</td><td class='note'>{E(e.check)}</td></tr>")
    names = reg.names()
    c = Counter(st[0] for st, _ in names.values())
    onto = L.onto
    base_dims = reg.base.dims
    drows = []
    for dn, d in onto.dims.items():
        layer = "本體" if dn in base_dims else "型層"
        drows.append(f"<tr><td class='k'>{E(dn)}</td><td>{E(layer)}</td><td>{E(d.applies or '一切' + d.sort)}</td><td>{E('、'.join(d.values))}</td></tr>")
    body = f"""<p>庫的概念分三種：<b>門</b>是分類的維度（三性、斷非斷、繫不繫……），每個法在一門中恰取一值；<b>定義</b>是由門值組成的類（「染：不善或有覆無記」「十二處」「二十二根」）；<b>名目</b>是《俱舍萬字》的列舉，記下每個名在庫中是甚麼。藍色的名已有形式定義，白色的只登記了名。</p>
<h2 id="wanzi">《俱舍萬字》的覆蓋：{sum(1 for p in paras if covered[p[0]])}/{len(paras)} 段</h2>
<p>一段「有著落」，是指它是一條名目，或庫中某條目的出處引了它。命令：<code>python3 -m kosa 萬字</code>。</p>
<div class="scroll"><table><thead><tr><th>節</th><th>節名</th><th class="num">有著落</th><th style="width:30%"></th></tr></thead><tbody>{srows}</tbody></table></div>
<details><summary>尚無著落的 {sum(len(v[3]) for v in secs.values())} 段</summary><div class="scroll"><table><tbody>{miss}</tbody></table></div></details>
<h2 id="mingmu">名目：{len(reg.entries)} 條、{len(names)} 個名</h2>
<p>地位：{'、'.join(f'{k} {v}' for k, v in c.most_common())}。名目在倉庫 <code>本體/名目.kosa</code>；一個名要變成形式定義，在 <code>本體/定義.kosa</code> 或 <code>型/定義.kosa</code> 寫定義即可。頭與成員都有定義者，機器在門值組合上核對外延。</p>
<details><summary>全部名目</summary><div class="scroll"><table class="stack"><thead><tr><th>段</th><th>頭</th><th>成員</th><th>外延核對</th></tr></thead><tbody>{''.join(ent)}</tbody></table></div></details>
<h2 id="dims">門：{len(onto.dims)} 個</h2>
<p>本體的門用於命題庫與型層；型層的門目前只在型層用，命題庫要用時移入本體。</p>
<details><summary>全部門</summary><div class="scroll"><table class="stack"><thead><tr><th>門</th><th>層</th><th>適用於</th><th>值</th></tr></thead><tbody>{''.join(drows)}</tbody></table></div></details>
<h2 id="defs">定義：{len(onto.defs)} 個</h2>
<p>全文在 <code>本體/定義.kosa</code>（只用本體之門者）與 <code>型/定義.kosa</code>（用到型層之門者）。</p>"""
    return page("concepts.html", "概念：門、定義、名目", body,
                deck=f"《俱舍萬字》{len(paras)} 段中 {sum(1 for p in paras if covered[p[0]])} 段有著落；{len(names)} 個名中 {sum(1 for st, _ in names.values() if st[0] not in ('名', '名目'))} 個有形式定義。")


# ───────────── 證明 ─────────────

def proofs_page(D):
    from .report import section_lean_guide, section_verses
    lc = D["lean"]
    rows = "".join(f"<tr><td><code>lean/Kosa/{E(k)}.lean</code></td><td class='num'>{v}</td><td class='note'>{E(LEAN_NOTE.get(k, ''))}</td></tr>" for k, v in lc.items())
    xing = f"""<h2 id="files">Lean 文件</h2>
<p>型層的定理是在型表上的有限計算，用 <code>decide +kernel</code> 由 Lean 內核逐一算過，不用 <code>native_decide</code>；命題庫的推導是手寫證明，定理名「«編號成立»」，前提恰是條目「依」所列的條目（<code>Check.lean</code> 自動檢驗）。每次提交，GitHub 重新檢查全部證明，並審核沒有用 propext、Classical.choice、Quot.sound 以外的公理。</p>
<div class="scroll"><table><thead><tr><th>文件</th><th class="num">定理</th><th>內容</th></tr></thead><tbody>{rows}</tbody></table></div>"""
    body = xing + section_lean_guide(D["R4"]) + section_verses(D["verse_groups"])
    return page("proofs.html", "證明：Lean 與引文核對", body,
                deck=f"Lean 定理共 {sum(lc.values())} 條；頌文引用逐字與 CBETA 核對。")


LEAN_NOTE = {"XingCount": "十二心生幾從幾、九十八隨眠的數目", "XingYuan": "能緣識頌、《發智》《婆沙》的句子",
             "XingSanTi": "十五部心三題的答案", "XingGuo": "《俱舍九題》第一題：五果諸頌的數目、等流的長行",
             "Proof4": "模組四（有覆無記色唯初靜慮繫）", "Proof5": "模組五（阿羅漢最後心）", "Proof6": "模組六（阿那含成就初靜慮）",
             "Proof7": "三道題", "Proof1": "模組一", "Module1": "模組一的導出"}


# ───────────── 案例 ─────────────

def md_page(fname, title, path, deck="", extra=""):
    text = path.read_text(encoding="utf-8")
    text = re.sub(r"^# .*\n", "", text, count=1)

    def link(h):
        if h.startswith(("http", "#")):
            return h
        return f"https://github.com/wanglu2016/kosa/blob/main/{h.lstrip('./')}"
    return page(fname, title, md(text, link=link, toc=True) + extra, deck=deck)


def cases_page(D):
    cards = """<div class="cards">
<div class="card"><h3>《俱舍九題》前三題</h3><p>諸業以諸法為何果；業在蘊處界中是何所攝；十二心無間相生。五果諸頌的數目由六因五果的規則推出，題網全部一致。</p><a class="more" href="case-jiuti.html">看說明 →</a></div>
<div class="card"><h3>十五部心三題</h3><p>五下分結、五上分結各容等無間生幾心；第三順上分結緣緣識；無尋無伺隨眠於第三勝處緣緣識隨增。型層由此而生。</p><a class="more" href="case-shiwu.html">看解答與形式化 →</a></div>
<div class="card"><h3>三道題</h3><p>五識俱思是意業嗎？哪些蘊處界中沒有任何律儀？幾地有樂受、生幾地容成就樂根？從解答到補庫、逐格判定、Lean 證明。</p><a class="more" href="three-questions.html">看案例頁 →</a></div>
<div class="card"><h3>壓縮：論書的陳述歸結為少數規則</h3><p>五果、十二心、九十八隨眠三組，消融逐條拿掉規則，看哪些數目跟著錯。</p><a class="more" href="compression.html">看報告 →</a></div>
</div>
<p>每一組案例都照同一個做法：作者出題 → 先不用庫，憑阿毘達磨知識寫詳細解答 → 用庫和 Lean 證明，證不出就補庫（補可重用的背景：門、型、定義、規則）→ 總結經驗，寫回工作手冊。</p>"""
    return page("cases.html", "案例：從一道題到機器證明", cards,
                deck="每組題都是庫的一次擴建：為答題補進去的概念與規則，以後的題也用得上。")


# ───────────── 路線圖 ─────────────

def roadmap_page(D):
    top = """<div class="box"><p><b>目標的三部分與現在的難處</b>（2026-11-29 的判斷）</p>
<p><b>已經拆掉的障礙</b>：表格式的「容不容」推理（型層）；讀法的不可檢驗——有數目可對的地方，規則寫錯藏不住。</p>
<p><b>剩下的難處</b>，按估計的難度：</p>
<ol>
<li><b>時間與過程</b>：得捨、退、練根、離染次第、成就隨時間變化（《俱舍九題》第四、五、八題）。要第三種模型：狀態與轉移。這是目前最大的結構性未知。</li>
<li><b>模態</b>：「必」與「容」（第一題例題1.6、1.7，第三題例題3.2 的四句問「必以某為因」）；定、容、唯、通、成就、現起各要有明確語義。</li>
<li><b>兩層之間的橋</b>：命題庫與型層各自自洽，還沒有連起來。</li>
<li><b>規模</b>：型的個數按門相乘，Lean 內核不記憶中間結果。</li>
<li><b>閉世界的風險</b>：型層的「不容」依賴規則寫全；沒有數目可對的地方，防線就薄。</li>
</ol>
<p>論師之間本有分歧之處，形式化不能消除，只能把每種口徑寫成不同的規則集，各自算出結論。</p></div>
<p>下面是倉庫工作手冊中的待辦全文（<code>.claude/skills/kosa-formalize/references/待辦.md</code>）：每一輪工作結束時更新，開新的工作時從「下一輪從這裡接著做」接起。工作手冊的其餘部分（流程、讀法凡例、坑、格式）見<a href="https://github.com/wanglu2016/kosa/tree/main/.claude/skills/kosa-formalize">倉庫</a>。</p>"""
    text = (ROOT / ".claude" / "skills" / "kosa-formalize" / "references" / "待辦.md").read_text(encoding="utf-8")
    text = re.sub(r"^# .*\n", "", text, count=1)
    return page("roadmap.html", "路線圖與交接", top + md(text, toc=True),
                deck="離最終目標還差甚麼；下一步從哪裡接著做。")


# ───────────── 附錄 ─────────────

def archive_page(D):
    from .report import section_ontology, section_language, section_m1, section_m2, section_m3
    onto = D["R1"]["module"].onto
    run = f"""<h2 id="run">本次生成</h2><p class="note">結構計算 {D['t_struct']:.0f} 秒，命題庫題庫 {D['t_bank']:.0f} 秒，型層與名目 {D['t_xing']:.0f} 秒。命題庫的世界至多 5 個法、2 個有情。</p>"""
    body = """<p>這一頁收較早的內容：命題語言的說明、v0.3 的概念表，以及 v0.1 的三個演示模組（照 2022 文檢驗、九十八隨眠、眾賢之矛盾）。這三個模組自帶前提，不用命題庫。</p>"""
    body += section_language(D["R1"]["module"]) + section_ontology(onto, D["R1"]["module"])
    body += section_m1(D["R1"]) + section_m2(D["R2"]) + section_m3(D["R3"]) + run
    return page("archive.html", "附錄：命題語言與早期演示", body)


# ───────────── 壓縮 ─────────────

def compression_page(D):
    from .compression_text import render_compression
    return page("compression.html", "論書的陳述，歸結為少數規則", render_compression(D),
                deck="五果、十二心、九十八隨眠三組實例：論中的數目與列舉，由型層的少數規則推出；逐條拿掉規則，看哪些數目跟著錯。",
                kicker="報告 · 逆推施設的初步實證")


# ───────────── 總裝 ─────────────

def build_site(out_dir: Path):
    from .report import fonts_available, build_assets
    from .case import build_case, PAGE
    D = collect()
    pages = {
        "index.html": home(D),
        "guide.html": md_page("guide.html", "使用指南", ROOT / "使用指南.md",
                              deck="從零學會用 Kosa：看網站、判定命題、問表格題、出題、補庫、查原文。每一節都有可以照著做的例子。"),
        "questions.html": questions(D),
        "types.html": types_page(D),
        "library.html": library_page(D),
        "concepts.html": concepts_page(D),
        "proofs.html": proofs_page(D),
        "cases.html": cases_page(D),
        "case-jiuti.html": md_page("cases.html", "《俱舍九題》前三題入庫說明", ROOT / "案例" / "九題前三題" / "說明.md"),
        "case-shiwu.html": md_page("cases.html", "十五部心三題：解答", ROOT / "案例" / "十五部心三題" / "解答.md",
                                   extra=md(re.sub(r"^# .*\n", "## 形式化說明\n", (ROOT / "案例" / "十五部心三題" / "形式化.md").read_text(encoding="utf-8"), count=1))),
        "compression.html": compression_page(D),
        "roadmap.html": roadmap_page(D),
        "archive.html": archive_page(D),
    }
    out_dir.mkdir(parents=True, exist_ok=True)
    for name, text in pages.items():
        (out_dir / name).write_text(text, encoding="utf-8")
    case = build_case(D["lib"], D["S"], out_dir / PAGE)
    build_assets(out_dir, "".join(pages.values()) + case, fonts_available())
    return out_dir / "index.html"
