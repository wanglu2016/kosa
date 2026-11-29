"""壓縮報告：論書的陳述歸結為少數規則（資料取自 案例/壓縮/消融.json，由 scripts/compression.py 算出）。

一頁兩個版本：圖表版（表格、熱圖），純文字版（只有自然段，便於轉貼）。純文字版另存 案例/壓縮/公眾號版.txt。
"""
from __future__ import annotations

import html
from pathlib import Path

E = html.escape
ROOT = Path(__file__).resolve().parent.parent

VERSES = {
    "五果": [("斷道有漏業，具足有五果，無漏業有四，謂唯除異熟。餘有漏善惡，亦四除離繫，餘無漏無記，三除前所除", 4),
           ("善等於善等，初有四二三，中有二三四，後二三三果", 9),
           ("過於三各四，現於未亦爾，現於現二果，未於未果三（後業無前果）", 9),
           ("同地有四果，異地二或三", 3),
           ("學於三各三，無學一三二，非學非無學，有二二五果", 9),
           ("見所斷業等，一一各於三，初有三四一，中二四三果，後有一二四", 9)],
    "十二心": [("欲界善生九，此復從八生；染從十生四；餘從五生七", 8),
            ("色善生十一，此復從九生；有覆從八生，此復生於六；無覆從三生，此復能生六", 6),
            ("無色善生九，此復從六生；有覆生從七；無覆如色辯", 6),
            ("學從四生五，餘從五生四", 4)],
    "九十八隨眠": [("欲見苦等斷，十七七八四", 5), ("色無色除瞋，餘等如欲說", 2), ("六行部界異，故成九十八", 1)],
}
TITLE = {"五果": "五果：諸業以諸法為何果", "十二心": "十二心無間相生", "九十八隨眠": "九十八隨眠"}


def _effective(g):
    items = g["rules"] + g["exclusions"]
    eff = [it for it in items if g["ablation"][it]["checks"] or g["ablation"][it]["cells"]]
    return items, eff


def _label(g, it):
    if it in g["rule_titles"]:
        return g["rule_titles"][it]
    gn, _, line = it.partition("：")
    return f"〔{gn}〕{line}"


def _kind(g, it):
    if it in g["rule_kinds"]:
        return "規則" if g["rule_kinds"][it] == "生成" else "定義"
    return "除"


def stats(comp):
    out = {}
    for name, g in comp["組"].items():
        items, eff = _effective(g)
        nums = [c for c in g["checks"] if not c.startswith(("型・驗",))]
        broken = sum(1 for it in eff for _ in [0] if g["ablation"][it]["checks"])
        out[name] = dict(items=items, eff=eff, nums=nums, checks=g["checks"], cells=g["cells"],
                         rules_eff=[it for it in eff if _kind(g, it) == "規則"],
                         defs_eff=[it for it in eff if _kind(g, it) == "定義"],
                         excl_eff=[it for it in eff if _kind(g, it) == "除"],
                         idle=[it for it in items if it not in eff], broken=broken, types=g["type_count"])
    return out


def heatmap(g, st):
    cols = st["checks"]
    head = "".join(f"<th title='{E(g['check_titles'].get(c, c))}' style='writing-mode:vertical-rl;padding:3px 0;font-size:11px'>{E(c.replace('型・', ''))}</th>" for c in cols)
    rows = []
    for it in st["eff"]:
        bad = set(g["ablation"][it]["checks"])
        tds = "".join(f"<td class='{'x' if c in bad else 'o'}'></td>" for c in cols)
        rows.append(f"<tr><th>{E(_kind(g, it))}　{E(_label(g, it))}</th>{tds}<th class='note'>{len(bad)} 條數目、{g['ablation'][it]['cells']} 格</th></tr>")
    return f"<div class='scroll'><table class='heat'><thead><tr><th></th>{head}<th></th></tr></thead><tbody>{''.join(rows)}</tbody></table></div>"


def plain_text(comp):
    S = stats(comp)
    w, s12, s98 = S["五果"], S["十二心"], S["九十八隨眠"]
    paras = [
        "說一切有部的論書有一個特點：許多頌本身就是數目。「欲界善生九，此復從八生」，是說十二心中，欲界善心之後容生九種心，它自己又容從八種心生起；「初有四二三，中有二三四，後二三三果」，是說善、不善、無記三類業，以善、不善、無記三類法為果，各有幾種果；「欲見苦等斷，十七七八四」，是說欲界見苦、見集、見滅、見道、修所斷五部，各有幾種隨眠。論師把一張一張的表格壓成這樣的頌，便於背誦，也便於核對——一個數目記錯了，前後就對不上。",
        "Kosa 是一個把有部阿毘達磨寫成機器能檢驗的形式的庫。在這個庫裡，我們把這些頌倒過來用：不把數目當作前提寫進去，而是寫下比數目更基本的規則——同類因要求自部、自地、相似；某一種心之後容生哪幾類心；哪些隨眠在哪一部不存在——然後讓機器從規則裡把數目算出來。算得出，說明規則與論書相合；算不出，就是規則寫錯了，或者讀法錯了。論書中的數目，成了檢驗我們理解的試題。",
        f"第一組是五果。《俱舍論》業品有六個頌回答「諸業以諸法為何果」：善等業以善等法、三世業以三世法、諸地業以諸地法、學等業以學等法、見所斷等業以見所斷等法，各為幾果，以及諸業各有幾果。六頌合起來是 {len(w['nums'])} 個數目。庫中寫的是六因與五果的規則：同類、遍行、異熟、俱有、相應、能作六因各自的條件，等無間緣取十二心相生，五果各由哪幾因所生，以及因果在三世中的先後。機器由這些規則算出了全部 {len(w['nums'])} 個數目，而且每一格是哪幾種果，也與《俱舍論》長行逐一相同；《俱舍論》與《順正理論》講不善業與無記法互為等流的四句長行，也一併推了出來。把題拆到每一格、每一果，共 {w['cells']} 格，全部與長行一致。",
        f"第二組是十二心無間相生。《俱舍論》根品用四個頌說十二心各自之後容生幾心、從幾心生，共 {len(s12['nums'])} 個數目；《俱舍九題》又逐格講了這張十二乘十二的表，共 {s12['cells']} 格。庫中寫的是十一條規則，每一條說一種心之後容生哪幾類心，例如色界善心之後，容生欲界善心（出定）、欲界無覆心（化心）、欲界染心（命終下生，只在異生）等十一心；另加一條：無間只在一個相續之內。{len(s12['nums'])} 個數目、{s12['cells']} 格全部由此推出。值得一說的是，這十一條規則是先照頌的數目寫的，《九題》的逐格講解是後來才拿來核對的，結果一格不差。",
        f"第三組是九十八隨眠。庫中先把隨眠按十隨眠、九地、五部，以及三性、所屬相續、緣境的方式分成一個一個的「型」，再寫下 {len(s98['items'])} 條排除，說哪些組合不存在，每條都有論據。其中決定數目的是 {len(s98['excl_eff'])} 條，例如「上二界無瞋」「修所斷無見、疑」「身見、邊見唯見苦所斷」「戒禁取不在見集、見滅所斷」。剩下的組合按界、部數一數，就是欲界三十六、色界三十一、無色界三十一，共九十八；欲界五部又恰是十、七、七、八、四。",
        f"光是推得出還不夠：也許規則寫得太多，其中有些是多餘的。所以我們做了「消融」：把規則一條一條拿掉，重算一遍，看哪些數目跟著錯。五果一組，參與計算的條目有 {len(w['items'])} 條，拿掉其中 {len(w['eff'])} 條（{len(w['rules_eff'])} 條規則、{len(w['defs_eff'])} 條定義、{len(w['excl_eff'])} 條排除），都會使某些數目或某些格出錯；十二心一組是 {len(s12['eff'])} 條；九十八隨眠一組是 {len(s98['eff'])} 條。這些是各自不可少的。其餘的條目單獨拿掉不影響這幾組數目，原因有兩種：一種是它服務於別的問題（如十五部心之間的細節、所緣、隨增）；另一種是兩條規則給出同樣的結論，互為後備——例如士用果既可由俱有、相應因得到，也可由等無間緣得到，只拿掉一條，另一條仍能補上。後一種提醒我們：單條消融找出的是必不可少的部分，真正最少的施設，還要考察這些互為後備的規則之間取哪一條。",
        f"這就是「逆推施設」想要的東西的樣子。阿毘達磨的論書有大量的陳述，其中多少是基本的設定（施設），多少是由設定推出來的？至少在這三組上，答案是清楚的：五果的 {len(w['nums'])} 個數目、十二心的 {len(s12['nums'])} 個數目與 {s12['cells']} 格、九十八隨眠的數目，都是少數規則的推論。論書中寫成頌的，大多是結論；真正的施設，藏在長行對因、對心、對隨眠的界定裡。",
        "這個結果也有它的限度。第一，規則是我們寫的，用的是我們的讀法；同一組數目，換一種寫法的規則也許同樣推得出，所以這裡給出的是「一組足夠、而且大多各有用處的規則」，不是唯一的、絕對最少的施設。第二，這種檢驗只在論書給出數目、列舉的地方有力；沒有數目可對的地方，規則寫錯就不容易發現。第三，型層的「不容」依賴規則寫全了：漏寫一條規則，機器會很自信地答錯。所以每組規則都要先過這一關：把論中的數目推出來，再拿去回答新的問題。",
        "但它說明了一件重要的事：阿毘達磨可以被當作一個可檢驗的體系來研究。論師在一千多年前把表格壓成頌，今天這些頌成了檢驗一個形式模型的試題；模型一旦通過了這些試題，就可以回答書上沒有寫的問題，例如「欲界見集所斷、遍行品的不善業，以色界法為何果」（答：只有增上果），並且說出理由：用了哪幾條規則，每條出自哪一頌。",
    ]
    return paras


def render_compression(D):
    comp = D.get("comp")
    if not comp:
        return "<p>尚未計算：運行 <code>python3 scripts/compression.py</code>。</p>"
    L = D.get("L")
    if L is not None:                       # 標題、頌取當前的規則文件（消融資料可能較舊）
        for g in comp["組"].values():
            for sid in g["rule_titles"]:
                try:
                    r = L.rule(sid)
                except KeyError:
                    continue
                g["rule_titles"][sid] = r.title
                g["rule_verses"][sid] = r.meta.get("頌", "")
    S = stats(comp)
    paras = plain_text(comp)
    (ROOT / "案例" / "壓縮" / "公眾號版.txt").write_text(
        "論書的陳述，歸結為少數規則——Kosa 逆推施設的一個初步實證\n\n" + "\n\n".join(paras) + "\n", encoding="utf-8")
    nav = """<nav class="toc-in"><a href="#rich">圖表版</a><a href="#plain">純文字版（可轉貼）</a><a href="#method">怎樣算的</a></nav>"""
    # 圖表版
    cards = []
    for name in ("五果", "十二心", "九十八隨眠"):
        s = S[name]
        main = len(s['rules_eff']) if s['rules_eff'] else len(s['excl_eff'])
        unit = "條規則" if s['rules_eff'] else "條排除"
        cards.append(f"""<div class="card"><h3>{E(TITLE[name])}</h3>
<p>論中 <b>{len(s['nums'])}</b> 個數目{f"、題網 <b>{s['cells']}</b> 格" if s['cells'] else ''}</p>
<p class="big">⟸ {main} {unit}</p>
<p class="note">起作用的條目共 {len(s['eff'])} 條：規則 {len(s['rules_eff'])}、定義 {len(s['defs_eff'])}、排除 {len(s['excl_eff'])}；每條拿掉都有數目跟著錯。</p></div>""")
    rich = [f"""<h2 id="rich">圖表版</h2>
<p>有部論書的許多頌本身就是數目：論師把表格壓成頌，便於背誦和核對。Kosa 不把這些數目當前提，而是寫下更基本的規則，讓機器把數目算出來；再逐條拿掉規則（消融），看哪些數目跟著錯。下面三組的結果是：<b>論書的一大批陳述，歸結為少數各有用處的規則</b>——這正是「逆推施設」想要的東西的樣子。</p>
<div class="cards">{''.join(cards)}</div>"""]
    for name in ("五果", "十二心", "九十八隨眠"):
        g = comp["組"][name]
        s = S[name]
        vs = "".join(f"<li>「{E(v)}」<span class='note'>（{n} 個數目）</span></li>" for v, n in VERSES[name])
        rl = "".join(f"<li><b>{E(_kind(g, it))}</b>　{E(_label(g, it))}" + (f"<span class='note'>　頌「{E(g['rule_verses'].get(it, ''))}」</span>" if g['rule_verses'].get(it) else "") + "</li>" for it in s["eff"])
        idle = "、".join(E(_label(g, it)) for it in s["idle"])
        rich.append(f"""<h3 id="g-{E(name)}">{E(TITLE[name])}</h3>
<div class="flowc"><div class="side"><b>論書說的</b><ul>{vs}</ul>{f"<p class='note'>另：題網 {s['cells']} 格（每格一果或一心）。</p>" if s['cells'] else ''}</div>
<div class="arr">⟸</div>
<div class="side"><b>由這 {len(s['eff'])} 條推出</b><p class="note">型 {s['types']} 個；這 {len(s['eff'])} 條各自拿掉，都有數目或格跟著錯（另有 {len(s['idle'])} 條單獨拿掉不影響這一組）。</p><details><summary>逐條列出</summary><ul>{rl}</ul></details></div></div>
<p class="note">熱圖：行是條目，列是論中的數目與句子（「計」「善等」「三世」……是型層檢驗的編號）；紅格表示拿掉這一行的條目，這一列就推不出了。</p>
{heatmap(g, s)}
{f"<details><summary>參與計算但拿掉也不影響這一組的 {len(s['idle'])} 條</summary><p class='note'>{idle}</p><p class='note'>它們或服務於別的問題（十五部心的細節、所緣、隨增），或與別的條目互為後備（如士用果既由俱有、相應因得，也由等無間緣得：只拿掉一條，另一條補上）。</p></details>" if s['idle'] else ''}""")
    rich.append("""<h3>這說明了甚麼，又沒有說明甚麼</h3>
<div class="two"><div class="box"><b>說明了</b><p>阿毘達磨可以當作一個可檢驗的體系來研究：頌的數目是試題，規則是答卷。通過了試題的規則，可以回答書上沒有的問題，並說出理由（用了哪幾條規則、出自哪一頌）。施設與推出的界線，在這三組上可以由機器算出來。</p></div>
<div class="box"><b>沒有說明</b><p>這不是唯一的、絕對最少的施設：規則是我們的寫法，換一種寫法也許同樣推得出。檢驗只在論書給出數目、列舉的地方有力。型層的「不容」依賴規則寫全：漏一條，機器就會很自信地答錯。</p></div></div>""")
    plain = f"""<h2 id="plain">純文字版<button class="copy" onclick="navigator.clipboard.writeText(document.getElementById('plaintext').innerText)">複製全文</button></h2>
<p class="note">只有自然段，便於貼到公眾號等處。同一內容另存於倉庫 <code>案例/壓縮/公眾號版.txt</code>。</p>
<div id="plaintext" class="plain"><p><b>論書的陳述，歸結為少數規則——Kosa 逆推施設的一個初步實證</b></p>{''.join(f'<p>{E(p)}</p>' for p in paras)}</div>"""
    method = f"""<h2 id="method">怎樣算的</h2>
<p>三組各取型層的一部分：五果一組是品層之型與六因、五果、世的規則，以及它們所依的十二心無間規則；十二心一組是界層之心與十一條無間規則、兩條相續規則；九十八隨眠一組是隨眠之型的排除條件。「消融」是把一條規則（或型的一條排除）拿掉，重建型的世界，重算該組全部檢驗與題網，記下哪些變了。資料：<code>案例/壓縮/消融.json</code>（{E(comp['生成時間'])}），由 <code>python3 scripts/compression.py</code> 重算（約十分鐘；每次消融只重建該組要用的關係）。</p>"""
    return nav + "".join(rich) + plain + method
