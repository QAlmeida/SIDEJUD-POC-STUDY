#!/usr/bin/env python3
import sys
import io
from pathlib import Path
import unicodedata
import argparse

REPLACEMENTS = {
    'á':'a','à':'a','â':'a','ã':'a','ä':'a',
    'Á':'A','À':'A','Â':'A','Ã':'A','Ä':'A',
    'é':'e','è':'e','ê':'e','ë':'e',
    'É':'E','È':'E','Ê':'E','Ë':'E',
    'í':'i','ì':'i','î':'i','ï':'i',
    'Í':'I','Ì':'I','Î':'I','Ï':'I',
    'ó':'o','ò':'o','ô':'o','õ':'o','ö':'o',
    'Ó':'O','Ò':'O','Ô':'O','Õ':'O','Ö':'O',
    'ú':'u','ù':'u','û':'u','ü':'u',
    'Ú':'U','Ù':'U','Û':'U','Ü':'U',
    'ç':'c','Ç':'C','ñ':'n','Ñ':'N'
}

def replace_char(ch: str) -> str:
    return REPLACEMENTS.get(ch, ch)


def process_text(text: str) -> (str, bool):
    # Replace accented characters only when outside of single or double quoted segments
    out_chars = []
    in_double = False
    in_single = False
    changed = False
    i = 0
    while i < len(text):
        ch = text[i]
        if ch == '"' and not in_single:
            in_double = not in_double
            out_chars.append(ch)
            i += 1
            continue
        if ch == "'" and not in_double:
            in_single = not in_single
            out_chars.append(ch)
            i += 1
            continue
        if not in_double and not in_single:
            new_ch = replace_char(ch)
            out_chars.append(new_ch)
            if new_ch != ch:
                changed = True
        else:
            out_chars.append(ch)
        i += 1
    return ''.join(out_chars), changed


def process_file(path: Path, dry_run: bool=False):
    text = path.read_text(encoding='utf-8')
    new_text, changed = process_text(text)
    if changed:
        if dry_run:
            print(f"MODIFIED (dry): {path}")
        else:
            backup = path.with_suffix(path.suffix + '.bak')
            path.write_text(new_text, encoding='utf-8')
            backup.write_text(text, encoding='utf-8')
            print(f"MODIFIED: {path} (backup: {backup.name})")
    return changed


def main():
    parser = argparse.ArgumentParser(description='Strip accents outside quoted strings in .robot files')
    parser.add_argument('--path', '-p', default='.', help='Repository root path')
    parser.add_argument('--dry-run', action='store_true', help='Do not modify files, only list')
    args = parser.parse_args()

    root = Path(args.path)
    robot_files = list(root.rglob('*.robot'))
    # also include .robot.bak files
    robot_files += list(root.rglob('*.robot.bak'))
    modified = []
    for f in robot_files:
        try:
            # If processing a .robot.bak, produce/overwrite the corresponding .robot file
            if str(f).endswith('.robot.bak'):
                text = f.read_text(encoding='utf-8')
                new_text, changed = process_text(text)
                target_path = Path(str(f)[:-4])  # remove trailing .bak
                if changed:
                    # backup existing target if present
                    if target_path.exists():
                        backup_target = target_path.with_name(target_path.name + '.orig.bak')
                        if not backup_target.exists():
                            backup_target.write_text(target_path.read_text(encoding='utf-8'), encoding='utf-8')
                    target_path.write_text(new_text, encoding='utf-8')
                    print(f"UPDATED from .bak: {target_path} (source: {f.name})")
                    modified.append(str(target_path))
                else:
                    # even if no change, ensure target exists
                    if not target_path.exists():
                        target_path.write_text(text, encoding='utf-8')
                        modified.append(str(target_path))
            else:
                ch = process_file(f, dry_run=args.dry_run)
                if ch:
                    modified.append(str(f))
        except Exception as e:
            print(f"ERROR processing {f}: {e}")
    print('\nSummary:')
    print(f'Total .robot files scanned: {len(robot_files)}')
    print(f'Total modified: {len(modified)}')
    return 0

if __name__ == '__main__':
    sys.exit(main())
