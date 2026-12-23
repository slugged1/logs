return function(info_page, make, text)
    local updates_box = make("Frame", info_page, {
        Name = "updates_box", Position = UDim2.fromOffset(8, 90), Size = UDim2.new(1, -16, 0, 174),
        BorderSizePixel = 0, BackgroundTransparency = 0.45, ZIndex = 2,
    }, "row")
    local updates_title = text(updates_box, "Updates", 8, 6, 60, 12)
    local title_width = game:GetService("TextService"):GetTextSize("Updates", 12, Enum.Font.Arial, Vector2.new(200, 20)).X
    updates_title.Size = UDim2.fromOffset(title_width + 2, 17)
    make("Frame", updates_box, {
        Name = "title_line", Position = UDim2.fromOffset(8 + title_width + 8, 14),
        Size = UDim2.new(1, -(8 + title_width + 8 + 8), 0, 1), BorderSizePixel = 0, ZIndex = 3,
    }, "divider")
    local changelog = {
        {date = "12/16/26", changes = {{type = "added", text = "Support for Dahood"}}},
    }
    local change_styles = {
        added = {"+", "toggle_on"}, fixed = {"~", "accent"}, removed = {"-", "muted"},
    }
    local update_y = 30
    for _, entry in ipairs(changelog) do
        text(updates_box, entry.date, 8, update_y, 70, 11, "muted")
        update_y = update_y + 18
        for _, change in ipairs(entry.changes) do
            local style = change_styles[change.type]
            text(updates_box, style[1], 8, update_y, 12, 12, style[2])
            local label = text(updates_box, change.type .. " " .. change.text, 22, update_y, 250, 12)
            label.TextWrapped = true
            local height = math.max(17, game:GetService("TextService"):GetTextSize(label.Text, 12, Enum.Font.Arial, Vector2.new(250, 10000)).Y)
            label.Size = UDim2.fromOffset(250, height)
            update_y = update_y + height + 3
        end
        update_y = update_y + 8
    end
    local updates_height = math.max(174, update_y + 8)
    updates_box.Size = UDim2.new(1, -16, 0, updates_height)
    info_page.CanvasSize = UDim2.fromOffset(0, math.max(280, 90 + updates_height + 8))
end
