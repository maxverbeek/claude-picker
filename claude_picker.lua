Name = "claudesessions"
NamePretty = "Claude sessions"
Icon = "utilities-terminal"
Description = "re-open a Claude Code session in its directory"
FixedOrder = true
Terminal = true
Action = "claude-picker resume %VALUE%"

function GetEntries()
    local handle = io.popen("claude-picker list --json")
    local sessions = jsonDecode(handle:read("*a"))
    handle:close()

    local entries = {}
    for _, s in ipairs(sessions) do
        table.insert(entries, {
            Text = s.title,
            Subtext = s.subtext,
            Value = s.id,
            Preview = "claude-picker preview " .. s.id,
            PreviewType = "command",
        })
    end
    return entries
end
