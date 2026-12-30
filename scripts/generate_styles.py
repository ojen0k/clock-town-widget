#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 ojen0k
# SPDX-License-Identifier: GPL-3.0-or-later


"""Generate clock palettes from original SVGs; standard library only."""
from pathlib import Path
import argparse
import re
import xml.etree.ElementTree as ET

FILES = ('center_cap.svg', 'day_icon.svg', 'hour_dial.svg', 'minute_ring.svg', 'night_icon.svg', 'top_pointer.svg')
COLORS = ('#502d16','#deaa87','#00ffff','#ff0000','#ffff00','#bbe5e5','#61c2c2','#144d58','#2bc7ad','#d38d5f','#e9c6af','#800000','#008080','#006488','#000c10','#fde4ab')
PALETTES = {
    'dark': dict(zip(COLORS, ('#20242a','#737f8d','#79b8d1','#c35c70','#a8b5c4','#cbd5df','#455563','#26323e','#647b86','#8c7770','#b7a9a2','#743747','#496a79','#435d78','#10141b','#c8d0db'))),
    'golden': dict(zip(COLORS, ('#49351d','#c69a56','#ffdf92','#a85d29','#ffe3a1','#f8e5ba','#ae813b','#62451f','#d1a656','#bb8042','#e7c899','#793e22','#8e682f','#9b7335','#241a10','#fff0bf'))),
    'monochrome': dict(zip(COLORS, ('#303030','#a0a0a0','#f0f0f0','#777777','#e0e0e0','#ededed','#999999','#484848','#bcbcbc','#888888','#d0d0d0','#555555','#686868','#666666','#111111','#f4f4f4'))),
}

# Termina-inspired palettes (same order as COLORS).
PALETTES.update({
    'clock_town': dict(zip(COLORS, ('#58382d', '#d9b78b', '#73d2c5', '#d84c35', '#f4cb57', '#f5e1b8', '#4d9292', '#245758', '#7bb7a3', '#b86e47', '#e6c4a0', '#873c32', '#427c80', '#315d70', '#201a22', '#ffe4a1'))),
    'woodfall': dict(zip(COLORS, ('#263d28', '#a8b96a', '#9ae8ad', '#e58a42', '#e3ce63', '#d9e8b0', '#527b42', '#263f31', '#8ba84d', '#92643f', '#e1c48a', '#863e28', '#396b4d', '#456a38', '#14241a', '#f3dfa0'))),
    'great_bay': dict(zip(COLORS, ('#173b53', '#b4dce0', '#56e8eb', '#ee9576', '#f8d68e', '#e3f8f5', '#3599b1', '#184d72', '#60d5c8', '#d1a978', '#f3e5c9', '#9e574d', '#258a9c', '#25698b', '#10283b', '#fff0c9'))),
    'snowhead_winter': dict(zip(COLORS, ('#2e425e', '#c5dfef', '#9ff4ff', '#e8a6b0', '#f0f7ff', '#e9faff', '#729fc5', '#3b608b', '#a6dbea', '#8294ae', '#d6e3f0', '#946a86', '#5686aa', '#487398', '#172638', '#ffffff'))),
    'snowhead_spring': dict(zip(COLORS, ('#49563b', '#d7d8a2', '#8fe1ce', '#e68d9d', '#f8df72', '#f4f0ce', '#7da85b', '#41674d', '#a7d17b', '#b48b62', '#e8c9ae', '#a85f70', '#5b9d82', '#557b59', '#293e31', '#fff2b0'))),
    'ikana_canyon': dict(zip(COLORS, ('#393039', '#b8a58c', '#87b6a6', '#c46b51', '#c5ae69', '#d9cbb4', '#827568', '#4c4946', '#9aab83', '#a97752', '#d0b69a', '#773c39', '#637c72', '#655952', '#201c24', '#e4d5a9'))),
    'the_moon': dict(zip(COLORS, ('#254d36', '#cde9ac', '#e4f9ff', '#f4c27c', '#fff4b0', '#fffff1', '#85bd56', '#396e49', '#a7d967', '#9b8059', '#f2e8c7', '#99734b', '#6baeb1', '#4d8c5e', '#19382b', '#ffffe4'))),
    'majora_mask': dict(zip(COLORS, ('#43205e', '#e4a1c8', '#50e1d2', '#f54c65', '#ffd333', '#f5dcaa', '#9444a3', '#401c63', '#58cb9a', '#e78339', '#f5b96c', '#9c2150', '#237e91', '#54348c', '#1c102c', '#fff0a3'))),
})

# Match paint declarations only, not geometry, IDs or arbitrary text.
PAINT = re.compile(r'(?i)(\b(?:fill|stroke|stop-color)\s*(?:[:=])\s*["\']?\s*)(#[0-9a-f]{6})(?![0-9a-f])')
IMAGE = re.compile(r'<(?:[\w.-]+:)?image\b[^>]*(?:/>|>.*?</(?:[\w.-]+:)?image\s*>)', re.S)

def clean_svg(text):
    root = ET.fromstring(text)
    images = [e for e in root.iter() if e.tag.rsplit('}',1)[-1] == 'image']
    for e in images:
        if not re.search(r'(?:^|;)\s*display\s*:\s*none\s*(?:;|$)', e.get('style','')):
            raise ValueError('Unexpected visible or unverified raster image; inspect SVG manually.')
    if images:
        text, count = IMAGE.subn('', text)
        if count != len(images):
            raise ValueError('Could not safely remove hidden images.')
    ET.fromstring(text)
    return text

def generate(source, output, clean_classic=False):
    source, output = source.resolve(), output.resolve()
    originals = {name: clean_svg((source/name).read_text(encoding='utf-8')) for name in FILES}
    palettes = dict(PALETTES)
    if clean_classic:
        palettes['classic'] = {}
    for style, mapping in palettes.items():
        dest = output/style
        if dest.resolve() == source:
            raise ValueError('Refusing to overwrite original SVGs.')
        dest.mkdir(parents=True, exist_ok=True)
        for name, text in originals.items():
            result = PAINT.sub(lambda m: m[1] + mapping.get(m[2].lower(), m[2]), text)
            ET.fromstring(result)
            (dest/name).write_text(result, encoding='utf-8')
        print(f'{style}: {len(FILES)} SVGs')

if __name__ == '__main__':
    default = Path(__file__).resolve().parent.parent/'plasmoid'/'contents'/'img'
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source', type=Path, default=default/'classic')
    parser.add_argument('--output', type=Path, default=default)
    parser.add_argument('--clean-classic', action='store_true', help='Also export a clean classic copy to a separate output directory')
    args = parser.parse_args()
    generate(args.source, args.output, args.clean_classic)
