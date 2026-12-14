#!/usr/bin/env python3
"""Gera ~/.config/zed/themes/pomme.json a partir do colors.toml do tema ativo do pomme.

Rodado pelo hook ~/.config/pomme/hooks/theme-set.d/zed-theme a cada troca de tema
e pelo install/zed.sh. O Zed recarrega o arquivo sozinho.
"""

import json
import os
import sys
import tomllib
from pathlib import Path

HOME = Path.home()
COLORS = HOME / ".local/state/pomme/current/theme/colors.toml"
OUT = Path(os.environ.get("XDG_CONFIG_HOME") or HOME / ".config") / "zed/themes/pomme.json"


def a(color: str, alpha: str) -> str:
    """Cor #rrggbb com canal alfa em hex (ex.: '40')."""
    return color[:7] + alpha


def main() -> int:
    if not COLORS.exists():
        print(f"zed-theme: {COLORS} não existe, nada a fazer", file=sys.stderr)
        return 0

    c = tomllib.loads(COLORS.read_text())
    g = lambda k, d=None: c.get(k, c.get(d) if d else None)  # noqa: E731

    bg = g("background")
    fg = g("foreground")
    accent = g("accent", "blue")
    muted = g("muted", "dark_foreground")
    dark_bg = g("dark_background", "background")
    darker_bg = g("darker_background", "dark_background")
    lighter_bg = g("lighter_background", "selection")
    selection = g("selection", "lighter_background")
    red, green, yellow = g("red"), g("green"), g("yellow")
    blue, magenta, cyan = g("blue"), g("magenta"), g("cyan")
    orange = g("orange", "yellow")
    appearance = "light" if c.get("mode") == "light" else "dark"

    def br(name: str) -> str:
        return g(f"bright_{name}", name)

    style = {
        "background": dark_bg,
        "surface.background": dark_bg,
        "elevated_surface.background": dark_bg,
        "panel.background": dark_bg,
        "panel.focused_border": accent,
        "status_bar.background": darker_bg,
        "title_bar.background": darker_bg,
        "title_bar.inactive_background": darker_bg,
        "toolbar.background": bg,
        "tab_bar.background": dark_bg,
        "tab.active_background": bg,
        "tab.inactive_background": dark_bg,
        "border": lighter_bg,
        "border.variant": lighter_bg,
        "border.focused": accent,
        "border.selected": accent,
        "border.disabled": lighter_bg,
        "text": fg,
        "text.muted": g("light_foreground", "foreground"),
        "text.placeholder": muted,
        "text.disabled": muted,
        "text.accent": accent,
        "icon": fg,
        "icon.muted": muted,
        "icon.accent": accent,
        "element.background": lighter_bg,
        "element.hover": a(selection, "cc"),
        "element.active": selection,
        "element.selected": selection,
        "ghost_element.background": "#00000000",
        "ghost_element.hover": a(selection, "99"),
        "ghost_element.active": selection,
        "ghost_element.selected": selection,
        "drop_target.background": a(accent, "33"),
        "scrollbar.thumb.background": a(muted, "55"),
        "scrollbar.thumb.hover_background": a(muted, "99"),
        "scrollbar.track.background": "#00000000",
        "search.match_background": a(accent, "40"),
        "editor.background": bg,
        "editor.foreground": fg,
        "editor.gutter.background": bg,
        "editor.active_line.background": a(lighter_bg, "80"),
        "editor.line_number": muted,
        "editor.active_line_number": fg,
        "editor.indent_guide": a(lighter_bg, "aa"),
        "editor.indent_guide_active": muted,
        "editor.invisible": a(muted, "88"),
        "editor.wrap_guide": a(lighter_bg, "aa"),
        "editor.document_highlight.read_background": a(accent, "22"),
        "editor.document_highlight.write_background": a(accent, "33"),
        "terminal.background": bg,
        "terminal.foreground": fg,
        "terminal.ansi.black": darker_bg,
        "terminal.ansi.red": red,
        "terminal.ansi.green": green,
        "terminal.ansi.yellow": yellow,
        "terminal.ansi.blue": blue,
        "terminal.ansi.magenta": magenta,
        "terminal.ansi.cyan": cyan,
        "terminal.ansi.white": fg,
        "terminal.ansi.bright_black": muted,
        "terminal.ansi.bright_red": br("red"),
        "terminal.ansi.bright_green": br("green"),
        "terminal.ansi.bright_yellow": br("yellow"),
        "terminal.ansi.bright_blue": br("blue"),
        "terminal.ansi.bright_magenta": br("magenta"),
        "terminal.ansi.bright_cyan": br("cyan"),
        "terminal.ansi.bright_white": g("bright_foreground", "foreground"),
        "error": red,
        "warning": yellow,
        "info": blue,
        "hint": muted,
        "success": green,
        "created": green,
        "modified": yellow,
        "deleted": red,
        "conflict": orange,
        "hidden": muted,
        "ignored": muted,
        "players": [
            {"cursor": accent, "selection": a(accent, "40"), "background": accent},
            {"cursor": cyan, "selection": a(cyan, "40"), "background": cyan},
            {"cursor": magenta, "selection": a(magenta, "40"), "background": magenta},
            {"cursor": green, "selection": a(green, "40"), "background": green},
        ],
        "syntax": {
            "comment": {"color": muted, "font_style": "italic"},
            "comment.doc": {"color": muted, "font_style": "italic"},
            "keyword": {"color": red},
            "string": {"color": yellow},
            "string.escape": {"color": magenta},
            "string.regex": {"color": orange},
            "number": {"color": magenta},
            "boolean": {"color": magenta},
            "constant": {"color": magenta},
            "function": {"color": green},
            "constructor": {"color": cyan},
            "type": {"color": cyan},
            "variable": {"color": fg},
            "variable.special": {"color": orange},
            "property": {"color": fg},
            "attribute": {"color": cyan},
            "tag": {"color": red},
            "operator": {"color": red},
            "punctuation": {"color": g("light_foreground", "foreground")},
            "punctuation.bracket": {"color": g("light_foreground", "foreground")},
            "punctuation.delimiter": {"color": g("light_foreground", "foreground")},
            "label": {"color": accent},
            "link_uri": {"color": cyan},
            "link_text": {"color": accent},
            "title": {"color": accent, "font_weight": 700},
            "emphasis": {"font_style": "italic"},
            "emphasis.strong": {"font_weight": 700},
        },
    }

    theme = {
        "$schema": "https://zed.dev/schema/themes/v0.2.0.json",
        "name": "Pomme",
        "author": "gerado pelo pomme",
        "themes": [{"name": "Pomme", "appearance": appearance, "style": style}],
    }

    OUT.parent.mkdir(parents=True, exist_ok=True)
    tmp = OUT.with_suffix(".tmp")
    tmp.write_text(json.dumps(theme, indent=2) + "\n")
    tmp.replace(OUT)
    return 0


if __name__ == "__main__":
    sys.exit(main())
