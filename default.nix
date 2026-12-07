{
  pkgs ? import <nixpkgs> { },
}:
# claude and fzf are deliberately left to PATH: the claude to resume with is the
# one the user runs, not a pinned copy.
pkgs.runCommand "claude-picker" { buildInputs = [ pkgs.python3 ]; } ''
  install -Dm755 ${./claude-picker} $out/bin/claude-picker
  patchShebangs $out/bin
  $out/bin/claude-picker selftest
  install -Dm644 ${./claude_picker.lua} $out/share/elephant/menus/claude_picker.lua
  substituteInPlace $out/share/elephant/menus/claude_picker.lua \
    --replace-fail 'claude-picker ' "$out/bin/claude-picker "
''
