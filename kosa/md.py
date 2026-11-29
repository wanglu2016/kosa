"""極簡的 Markdown → HTML：標題、段落、列表（可嵌套一層）、表格、代碼塊、引文、粗體、行內代碼、鏈接。
只為把倉庫中的說明文件（使用指南、案例、待辦）放上網站，不追求完整。"""
from __future__ import annotations

import html
import re

E = html.escape


def inline(s: str, link=None) -> str:
    parts = re.split(r"(`[^`]+`)", s)
    out = []
    for p in parts:
        if p.startswith("`") and p.endswith("`") and len(p) > 1:
            out.append(f"<code>{E(p[1:-1])}</code>")
            continue
        t = E(p)
        t = re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", t)
        t = re.sub(r"~~(.+?)~~", r"<s>\1</s>", t)

        def lk(m):
            href = m.group(2)
            if link:
                href = link(href)
            return f'<a href="{href}">{m.group(1)}</a>'
        t = re.sub(r"\[([^\]]+)\]\(([^)\s]+)\)", lk, t)
        t = re.sub(r"&lt;(https?://.+?)&gt;", r'<a href="\1">\1</a>', t)
        t = re.sub(r"(?<![\"'=>])(https?://[^\s<&）)，。]+)", r'<a href="\1">\1</a>', t)
        out.append(t)
    return "".join(out)


def slug(s: str) -> str:
    return re.sub(r"[\s：:、，。（）()「」《》〈〉/]+", "-", s.strip()).strip("-")[:40]


def render(text: str, link=None, toc=False) -> str:
    lines = text.splitlines()
    out, heads = [], []
    i = 0
    para = []

    def flush():
        if para:
            out.append("<p>" + inline(" ".join(x.strip() for x in para), link) + "</p>")
            para.clear()

    while i < len(lines):
        ln = lines[i]
        if ln.startswith("```"):
            flush()
            j = i + 1
            buf = []
            while j < len(lines) and not lines[j].startswith("```"):
                buf.append(lines[j])
                j += 1
            out.append("<pre>" + E("\n".join(buf)) + "</pre>")
            i = j + 1
            continue
        m = re.match(r"(#{1,4})\s+(.*)", ln)
        if m:
            flush()
            lv = len(m.group(1))
            lv = max(lv, 2) if lv == 1 else lv
            title = m.group(2).strip()
            sid = slug(title)
            heads.append((lv, title, sid))
            out.append(f'<h{lv} id="{E(sid)}">{inline(title, link)}</h{lv}>')
            i += 1
            continue
        if ln.strip().startswith("|") and i + 1 < len(lines) and re.match(r"^\s*\|?\s*:?-{2,}", lines[i + 1]):
            flush()
            rows = []
            j = i
            while j < len(lines) and lines[j].strip().startswith("|"):
                rows.append([c.strip() for c in lines[j].strip().strip("|").split("|")])
                j += 1
            head, body = rows[0], rows[2:]
            t = "<div class='scroll'><table><thead><tr>" + "".join(f"<th>{inline(c, link)}</th>" for c in head) + "</tr></thead><tbody>"
            t += "".join("<tr>" + "".join(f"<td>{inline(c, link)}</td>" for c in r) + "</tr>" for r in body)
            out.append(t + "</tbody></table></div>")
            i = j
            continue
        if re.match(r"^\s*([-*]|\d+\.)\s+", ln):
            flush()
            j = i
            items = []
            ordered = bool(re.match(r"^\s*\d+\.", ln))
            while j < len(lines) and (re.match(r"^\s*([-*]|\d+\.)\s+", lines[j]) or (lines[j].startswith("   ") and lines[j].strip())):
                mm = re.match(r"^(\s*)([-*]|\d+\.)\s+(.*)", lines[j])
                if mm:
                    items.append([len(mm.group(1)), mm.group(3)])
                else:
                    items[-1][1] += " " + lines[j].strip()
                j += 1
            base = items[0][0]
            html_items = []
            sub = []
            for ind, txt in items:
                if ind > base and html_items:
                    sub.append(txt)
                    continue
                if sub:
                    html_items[-1] += "<ul>" + "".join(f"<li>{inline(s, link)}</li>" for s in sub) + "</ul>"
                    sub = []
                html_items.append(inline(txt, link))
            if sub:
                html_items[-1] += "<ul>" + "".join(f"<li>{inline(s, link)}</li>" for s in sub) + "</ul>"
            tag = "ol" if ordered else "ul"
            out.append(f"<{tag}>" + "".join(f"<li>{x}</li>" for x in html_items) + f"</{tag}>")
            i = j
            continue
        if ln.startswith(">"):
            flush()
            j = i
            buf = []
            while j < len(lines) and lines[j].startswith(">"):
                buf.append(lines[j][1:].strip())
                j += 1
            out.append("<blockquote>" + inline(" ".join(buf), link) + "</blockquote>")
            i = j
            continue
        if not ln.strip():
            flush()
            i += 1
            continue
        para.append(ln)
        i += 1
    flush()
    body = "\n".join(out)
    if toc:
        items = [f'<a href="#{E(s)}">{E(t)}</a>' for lv, t, s in heads if lv == 2]
        if items:
            body = '<nav class="toc-in">' + "".join(items) + "</nav>\n" + body
    return body
