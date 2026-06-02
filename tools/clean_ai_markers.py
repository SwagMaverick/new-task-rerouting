#!/usr/bin/env python3
"""
Scan text files in the repository and remove emojis and common markers.
Creates a `.bak` backup for each modified file.
"""
import re
import sys
from pathlib import Path

TEXT_EXTS = {
 '.md', '.dart', '.yaml', '.yml', '.txt', '.json', '.xml', '.html', '.gradle',
 '.kt', '.iml', '.properties', '.java', '.ps1', '.sh', '.bat', '.yaml'
}

AI_PHRASES = [
 '', '', '', '', '', '',
 '', '', '', '', '', ':', ' -'
]

# Emoji and symbol ranges (covers most emoji blocks)
EMOJI_RANGES = (
 '\U0001F300-\U0001F5FF' # Misc Symbols and Pictographs
 '\U0001F600-\U0001F64F' # Emoticons
 '\U0001F680-\U0001F6FF' # Transport & Map
 '\U0001F1E0-\U0001F1FF' # Flags
 '\U00002702-\U000027B0'
 '\U000024C2-\U0001F251'
 '\u2600-\u26FF' # Misc symbols
 '\u2700-\u27BF' # Dingbats
)

try:
 emoji_re = re.compile(f'[{EMOJI_RANGES}]', flags=re.UNICODE)
except re.error:
 # Fallback: match common surrogate pairs and known chars
 emoji_re = re.compile('[\u2600-\u27BF\U0001F300-\U0001F6FF]', flags=re.UNICODE)

phrase_re = re.compile('|'.join(re.escape(p) for p in AI_PHRASES), flags=re.IGNORECASE)


def is_text_file(path: Path) -> bool:
 if path.suffix.lower() in TEXT_EXTS:
 return True
 # also include files with no extension but small size (likely text)
 try:
 return path.stat().st_size < 200_000 and b"\x00" not in path.read_bytes()[:4096]
 except Exception:
 return False


def clean_text(text: str) -> str:
 # remove phrases
 new = phrase_re.sub('', text)
 # remove emojis
 new = emoji_re.sub('', new)
 # remove leftover repeated spaces and normalize
 new = re.sub('[ \t]{2,}', ' ', new)
 new = re.sub(' +\n', '\n', new)
 # strip trailing spaces on each line
 new = '\n'.join(line.rstrip() for line in new.splitlines())
 return new


def main(root='.'):
 root = Path(root)
 modified = []
 for path in sorted(root.rglob('*')):
 if path.is_file():
 # skip common binary folders
 if any(part in ('build', '.git', 'ios', 'android', 'windows', 'macos', 'linux') for part in path.parts):
 continue
 if not is_text_file(path):
 continue
 try:
 text = path.read_text(encoding='utf-8')
 except Exception:
 try:
 text = path.read_text(encoding='latin-1')
 except Exception:
 continue
 cleaned = clean_text(text)
 if cleaned != text:
 bak = path.with_suffix(path.suffix + '.bak')
 bak.write_text(text, encoding='utf-8')
 path.write_text(cleaned, encoding='utf-8')
 modified.append(str(path))

 print(f'Processed files: {len(modified)}')
 for p in modified:
 print(' -', p)


if __name__ == '__main__':
 root_arg = sys.argv[1] if len(sys.argv) > 1 else '.'
 main(root_arg)