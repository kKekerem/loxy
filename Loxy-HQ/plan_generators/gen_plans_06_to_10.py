# -*- coding: utf-8 -*-
import os

def write_plan(filename, content):
    path = os.path.join('D:/Loxy-HQ/plan_generators', filename)
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    lines = len(content.splitlines())
    print(f"Generated {filename}: {lines} lines, {len(content)} bytes")
    return lines

if __name__ == '__main__':
    print("Plan 6-10 generator ready.")
