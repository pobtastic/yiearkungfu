#!/usr/bin/env python3
# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
import sys
import os
import argparse
from collections import OrderedDict
from math import log2

try:
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna
except ImportError:
    SKOOLKIT_HOME = os.environ.get('SKOOLKIT_HOME')
    if not SKOOLKIT_HOME:
        sys.stderr.write('SKOOLKIT_HOME is not set; aborting\n')
        sys.exit(1)
    if not os.path.isdir(SKOOLKIT_HOME):
        sys.stderr.write('SKOOLKIT_HOME={}; directory not found\n'.format(SKOOLKIT_HOME))
        sys.exit(1)
    sys.path.insert(0, SKOOLKIT_HOME)
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna

YIEARKUNGFU_HOME = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD_DIR = '{}/sources'.format(YIEARKUNGFU_HOME)
YIEARKUNGFU_Z80 = '{}/YieArKung-Fu.z80'.format(YIEARKUNGFU_HOME)

COLLISIONS_END = 0x7B90
POINTS = 0xAE6C
POINTS_ATTACKS = 0xAE6E
POINTS_ATTACKS_END = 0xAE8E
FIRST_ATTACK_FRAME = 0x04

# The address of each fighter's header. This starts with a pointer to their
# frames, and has a pointer to their collision data at offset 0x06.
FIGHTERS = (
    ('Oolong', 0x772E),
    ('Buchu', 0x776A),
    ('Star', 0x777E),
    ('Nuncha', 0x779C),
    ('Pole', 0x77B0),
    ('Club', 0x77C4),
    ('Fan', 0x77D8),
    ('Sword', 0x77EC),
    ('Tonfun', 0x7800)
)

# These have collision data, but their frame pointers don't lead to a graphic.
UNUSED_FRAMES = (('Star', 0x06), ('Nuncha', 0x06), ('Nuncha', 0x07))

JINGLES = (
    (0x7274, 'Stage Start', 'Played before a fight begins.'),
    (0x72AD, 'Stage Won', 'Played when the opponent has been beaten.'),
    (0x72E6, 'Life Lost', 'Played when the player has been beaten.')
)

HEIGHTS = ((0x04, 'high'), (0x02, 'middle'), (0x01, 'low'))
NOTES = ('C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B')


class YieArKungFu:
    def __init__(self, snapshot):
        self.snapshot = snapshot

    def address(self, addr):
        return self.snapshot[addr] + self.snapshot[addr + 0x01] * 0x100

    def note_name(self, pitch):
        # The ROM BEEPER routine takes 437500 / frequency - 30.125.
        frequency = 437500 / (pitch + 30.125)
        note = round(69 + 12 * log2(frequency / 440))
        return f'{NOTES[note % 12]}{note // 12 - 1}'

    def distances(self, addr):
        # Bits 0-3 are the start and bits 4-7 are the end, in steps of four.
        ranges = []
        for byte in self.snapshot[addr:addr + 0x02]:
            start, end = (byte & 0x0F) * 0x04, (byte >> 4) * 0x04
            if start == end:
                text = f'#N${start:02X}'
            else:
                text = f'#N${start:02X} to #N${end:02X}'
            if text not in ranges:
                ranges.append(text)
        return ' or '.join(ranges)

    def heights(self, byte):
        attack = [name for bit, name in HEIGHTS if (byte >> 4) & bit]
        safe = [name for bit, name in HEIGHTS if byte & bit]
        text = f"Attack height: {' and '.join(attack) or 'none'}."
        if len(safe) == len(HEIGHTS):
            text += " Can't be hit at any height."
        elif safe:
            text += f" Can't be hit by {' or '.join(safe)} attacks."
        return text

    def reach(self, byte):
        if byte == 0x00:
            return 'Reach: normal.'
        if byte < 0x80:
            return f'Reach: #N${byte:02X} pixels further than normal.'
        return f'Reach: #N${0x100 - byte:02X} pixels shorter than normal.'

    def get_collisions(self):
        fighters = [(n, self.address(h), self.address(h + 0x06)) for n, h in FIGHTERS]
        start = fighters[0][2]
        lines = [
            f'b ${start:04X} Table: Collisions',
            f'@ ${start:04X} label=Table_Collisions',
            f'D ${start:04X} Eight bytes for each frame of every fighter, used by #R$EDD3 to see who',
            '. has been hit.',
            '. #TABLE(default,centre,centre)',
            '. { =h Bytes | =h Meaning }',
            '. { #N$00 to #N$01 | Two ranges where a high attack hits this fighter }',
            '. { #N$02 to #N$03 | Two ranges where a middle attack hits this fighter }',
            '. { #N$04 to #N$05 | Two ranges where a low attack hits this fighter }',
            ". { #N$06 | Bits 4-7: attack height. Bits 0-3: heights it can't be hit at }",
            '. { #N$07 | How far the attack reaches, compared to a normal one }',
            '. TABLE#',
            '. The ranges are distances in pixels. Each one is stored in a single byte, in',
            '. steps of four pixels, with the start in bits 0-3 and the end in bits 4-7. They',
            '. are only listed once below if both of them are the same.'
        ]
        ends = [f[2] for f in fighters[1:]] + [COLLISIONS_END]
        for (name, frames, addr), end in zip(fighters, ends):
            lines.append(f'N ${addr:04X} {name}.')
            for frame in range((end - addr) // 0x08):
                if (name, frame) in UNUSED_FRAMES:
                    lines.append(f"N ${addr:04X} Frame #N${frame:02X} isn't used.")
                else:
                    graphic = self.address(frames + frame * 0x02)
                    lines.append(f'N ${addr:04X} Frame #N${frame:02X}: #R${graphic:04X}.')
                if frame == 0x00 and addr != start:
                    lines.append(f'@ ${addr:04X} label=Collisions_{name}')
                for offset, (_, height) in enumerate(HEIGHTS):
                    row = addr + offset * 0x02
                    lines.append(f'  ${row:04X},$02 {height.capitalize()}: {self.distances(row)}.')
                lines.append(f'  ${addr + 0x06:04X},$01 {self.heights(self.snapshot[addr + 0x06])}')
                lines.append(f'  ${addr + 0x07:04X},$01 {self.reach(self.snapshot[addr + 0x07])}')
                addr += 0x08
        lines.append('')
        return '\n'.join(lines)

    def get_jingles(self):
        lines = []
        for addr, title, description in JINGLES:
            lines.append(f'b ${addr:04X} Jingle: {title}')
            lines.append(f"@ ${addr:04X} label=Jingle_{title.replace(' ', '')}")
            lines.append(f'D ${addr:04X} {description}')
            lines.append(f'  ${addr:04X},$01 Number of notes: #N${self.snapshot[addr]:02X}.')
            count = self.snapshot[addr]
            addr += 0x01
            lines.append(f'N ${addr:04X} Each note has a pitch (two bytes), a duration and a repeat count.')
            for note in range(1, count + 1):
                pitch = self.address(addr)
                lines.append(f'N ${addr:04X} Note #N${note:02X}.')
                lines.append(f'W ${addr:04X},$02 Pitch: #N${pitch:04X} ({self.note_name(pitch)}).')
                lines.append(f'  ${addr + 0x02:04X},$01 Duration: #N${self.snapshot[addr + 0x02]:02X}.')
                lines.append(f'  ${addr + 0x03:04X},$01 Times to play it: #N${self.snapshot[addr + 0x03]:02X}.')
                addr += 0x04
            lines.append('')
        return '\n'.join(lines)

    def get_points(self):
        frames = self.address(FIGHTERS[0][1])
        lines = [
            f'b ${POINTS:04X} Table: Points',
            f'@ ${POINTS:04X} label=Table_Points',
            f'D ${POINTS:04X} The points for each attack, as two digits (thousands and hundreds).',
            f'. #R$F290 reads this from #R${POINTS_ATTACKS:04X}, for frame #N${FIRST_ATTACK_FRAME:02X} onwards.',
            f'  ${POINTS:04X},$02',
            f'@ ${POINTS_ATTACKS:04X} label=Table_Points_Attacks'
        ]
        for addr in range(POINTS_ATTACKS, POINTS_ATTACKS_END, 0x02):
            frame = FIRST_ATTACK_FRAME + (addr - POINTS_ATTACKS) // 0x02
            graphic = self.address(frames + frame * 0x02)
            points = self.snapshot[addr] * 1000 + self.snapshot[addr + 0x01] * 100
            lines.append(f'  ${addr:04X},$02 Frame #N${frame:02X} (#R${graphic:04X}): {points} points.')
        lines.append(f'  ${POINTS_ATTACKS_END:04X},$01')
        lines.append('')
        return '\n'.join(lines)


def run(subcommand):
    if not os.path.isdir(BUILD_DIR):
        os.mkdir(BUILD_DIR)
    if not os.path.isfile(YIEARKUNGFU_Z80):
        tap2sna.main(('-d', YIEARKUNGFU_HOME, '@{}/yiearkungfu.t2s'.format(YIEARKUNGFU_HOME)))
    yiearkungfu = YieArKungFu(get_snapshot(YIEARKUNGFU_Z80))
    ctlfile = '{}/{}.ctl'.format(BUILD_DIR, subcommand)
    with open(ctlfile, 'wt') as f:
        f.write(getattr(yiearkungfu, methods[subcommand][0])())


###############################################################################
# Begin
###############################################################################
methods = OrderedDict((
    ('collisions', ('get_collisions', 'Collisions table (31040-31631)')),
    ('jingles', ('get_jingles', 'Jingles (29300-29466)')),
    ('points', ('get_points', 'Points table (44652-44686)')),
))
subcommands = '\n'.join('  {} - {}'.format(k, v[1]) for k, v in methods.items())
parser = argparse.ArgumentParser(
    usage='%(prog)s SUBCOMMAND',
    description="Produce a ctl file snippet for \"Yie Ar Kung-Fu\". SUBCOMMAND must be one of:\n\n{}".format(
        subcommands),
    formatter_class=argparse.RawTextHelpFormatter,
    add_help=False
)
parser.add_argument('subcommand', help=argparse.SUPPRESS, nargs='?')
namespace, unknown_args = parser.parse_known_args()
if unknown_args or namespace.subcommand not in methods:
    parser.exit(2, parser.format_help())
run(namespace.subcommand)
