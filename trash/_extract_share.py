import json
from pathlib import Path

p = Path(r"C:\Users\kirag\.cursor\projects\x-Project-GIS\agent-tools\6c8cb3fd-ebfe-4b09-b00c-f9e26152189a.txt")
data = json.loads(p.read_text(encoding="utf-8"))
out = Path(r"x:\Project\GIS\_share_extract.md")

lines = []
title = data.get("title")
lines.append(f"# {title}")
lines.append(f"conversation_id: {data.get('conversation_id')}")
lines.append(f"safe_urls: {json.dumps(data.get('safe_urls', []), ensure_ascii=False, indent=2)}")
lines.append("")

mapping = data.get("mapping", {})
msgs = []
for node in mapping.values():
    m = node.get("message")
    if not m:
        continue
    author = (m.get("author") or {}).get("role")
    content = m.get("content") or {}
    meta = m.get("metadata") or {}
    if meta.get("is_visually_hidden_from_conversation"):
        continue
    parts = content.get("parts") or []
    text_parts = []
    for part in parts:
        if isinstance(part, str):
            text_parts.append(part)
        elif isinstance(part, dict):
            text_parts.append(json.dumps(part, ensure_ascii=False)[:2000])
    text = "\n".join(text_parts).strip()
    if not text:
        continue
    msgs.append((m.get("create_time") or 0, author, text, content.get("content_type")))

msgs.sort(key=lambda x: x[0])
for i, (t, author, text, ctype) in enumerate(msgs, 1):
    lines.append(f"## [{i}] {author} ({ctype})")
    lines.append("")
    lines.append(text)
    lines.append("")
    lines.append("---")
    lines.append("")

out.write_text("\n".join(lines), encoding="utf-8")
print(f"Wrote {out} messages={len(msgs)} bytes={out.stat().st_size}")
print("TITLE:", title)
