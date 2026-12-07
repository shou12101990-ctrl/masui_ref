"""電子添文の再収集結果を薬剤マスタへ反映する.

更新するのは dose / packageInsertRevision / packageInsertUrl の3フィールドのみ.
禁忌・慎重投与は臨床安全に直結するため自動では触らず, findings として報告に回す.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path('/Users/s/Desktop/AI開発環境/アプリ/麻酔薬リファレンス')
FILES = sorted((ROOT / 'lib/data/drugs').glob('*.dart'))

data = json.loads(Path(sys.argv[1]).read_text())
groups = data['result']['groups']

by_name = {}
for g in groups:
    for it in g['items']:
        by_name[it['name']] = it


def dart_str(s: str) -> str:
    """Dart の単一引用符文字列に入れる形へ. 改行表現の混在をここで吸収する."""
    # エージェントによって実改行と "\n" の2文字が混在するので, 先に実改行へ寄せる
    s = s.replace('\\n', '\n')
    s = s.replace('\\', '\\\\')          # 残った単独のバックスラッシュ
    s = s.replace("'", r"\'").replace('$', r'\$')
    return s.replace('\n', r'\n')


def find_blocks(text: str):
    out = []
    for m in re.finditer(r'\bDrug\(', text):
        i = m.end() - 1
        depth = 0
        j = i
        in_str = None
        while j < len(text):
            c = text[j]
            if in_str:
                if c == '\\':
                    j += 2
                    continue
                if c == in_str:
                    in_str = None
            elif c in '"\'':
                in_str = c
            elif c == '(':
                depth += 1
            elif c == ')':
                depth -= 1
                if depth == 0:
                    break
            j += 1
        body = text[i:j]
        nm = re.search(r"name:\s*'((?:[^'\\]|\\.)*)'", body)
        out.append((m.start(), j + 1, nm.group(1) if nm else None))
    return out


def field_span(lines, field):
    """field: から始まるフィールドの (開始行, 終了行). 無ければ None."""
    for i, ln in enumerate(lines):
        if re.match(rf'\s*{field}:', ln):
            depth = 0
            for k in range(i, len(lines)):
                depth += (lines[k].count('(') + lines[k].count('[')
                          - lines[k].count(')') - lines[k].count(']'))
                if depth <= 0 and lines[k].rstrip().endswith(','):
                    return i, k
            return i, i
    return None


stats = {'dose': 0, 'rev': 0, 'url': 0, 'drugs': 0}
missing = set(by_name)
changed_detail = []

for path in FILES:
    text = path.read_text()
    for start, end, name in sorted(find_blocks(text), key=lambda b: -b[0]):
        if name is None or name not in by_name:
            continue
        it = by_name[name]
        block = text[start:end]
        lines = block.split('\n')
        touched = []

        def upsert(field, value, anchor_after):
            """フィールドを置換. 無ければ anchor_after の直後に挿入."""
            if not value.strip():
                return False
            lit = f"'{dart_str(value)}'"
            sp = field_span(lines, field)
            indent = '    '
            if sp:
                i, k = sp
                indent = re.match(r'\s*', lines[i]).group(0) or indent
                old = '\n'.join(lines[i:k + 1])
                new = f'{indent}{field}: {lit},'
                if old == new:
                    return False
                lines[i:k + 1] = [new]
                return True
            a = field_span(lines, anchor_after)
            pos = (a[1] + 1) if a else 1
            lines.insert(pos, f'{indent}{field}: {lit},')
            return True

        if upsert('dose', it['dose'], 'name'):
            stats['dose'] += 1
            touched.append('dose')
        if upsert('packageInsertRevision', it['packageInsertRevision'], 'mechanism'):
            stats['rev'] += 1
            touched.append('revision')
        if upsert('packageInsertUrl', it['packageInsertUrl'], 'packageInsertRevision'):
            stats['url'] += 1
            touched.append('url')

        if touched:
            stats['drugs'] += 1
            changed_detail.append(f'{name}: {", ".join(touched)}')
        text = text[:start] + '\n'.join(lines) + text[end:]
        missing.discard(name)
    path.write_text(text)

print(f"更新: {stats['drugs']}剤  (dose {stats['dose']} / revision {stats['rev']} / url {stats['url']})")
if missing:
    print(f'\nマスタに見つからず未反映 ({len(missing)}):')
    for m in sorted(missing):
        print('  -', m)
Path('/tmp/pi-changed.txt').write_text('\n'.join(changed_detail))
