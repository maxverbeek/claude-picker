# claude-picker

Find and re-open Claude Code sessions without remembering which directory
they were started in.

- `claude-picker`: fzf picker with a preview of the last turns; Enter does
  `cd <launch dir> && claude --resume <id>`. Searches the title, the directory
  and every prompt you typed.
- `claude_picker.lua`: the same list as an [elephant](https://github.com/abenz1267/elephant)
  menu for walker (`walker -m menus:claudesessions`), resuming in a new terminal.

The index is built from `~/.claude/projects/*/*.jsonl` and cached in
`~/.cache/claude-picker.json`, keyed on mtime and size, so only changed
transcripts are re-read.

## Install (NixOS)

`default.nix` is a plain `callPackage` function. It installs
`bin/claude-picker` and `share/elephant/menus/claude_picker.lua`; link the
latter into any `<xdg config dir>/elephant/menus/`:

```nix
let claude-picker = pkgs.callPackage <this repo> { }; in {
  environment.systemPackages = [ claude-picker ];
  environment.etc."xdg/elephant/menus/claude_picker.lua".source =
    "${claude-picker}/share/elephant/menus/claude_picker.lua";
}
```

## Test

`./claude-picker selftest` (also runs in the nix build).
