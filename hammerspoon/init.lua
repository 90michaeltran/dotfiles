hs.autoLaunch(true)

-- -- Maps mouse button 3 (usually middle button) to Control+Up Arrow.
-- mouseButtonTap = hs.eventtap.new({hs.eventtap.event.types.otherMouseDown, hs.eventtap.event.types.mouseDown}, function(event)
--     local btn = event:getProperty(hs.eventtap.event.properties['mouseEventButtonNumber'])
--     print('Mouse event type:', event:getType(), 'Button pressed:', btn)
--     if btn == 2 then
--         hs.osascript.applescript('tell application "System Events" to key code 126 using control down')
--         hs.alert.show('Mission Control triggered!', 0.5)
--         return true -- suppress original event
--     elseif btn == 4 then
--         hs.eventtap.keyStroke({'alt', 'shift'}, 'j')
--         return true -- suppress original event
--     elseif btn == 3 then
--         hs.eventtap.keyStroke({'alt', 'shift'}, 'k')
--         return true -- suppress original event
--     return false
-- end)
-- mouseButtonTap:start()

-- Autodetect 3-monitor setup and bind Cmd+Shift+9 to move mouse to leftmost monitor
local profileHotkeys = {}
local function disableProfileHotkeys()
    for _, hk in ipairs(profileHotkeys) do
        hk:disable()
        hk:delete()
    end
    profileHotkeys = {}
end

local function setupProfiles()
    disableProfileHotkeys()
    local screens = hs.screen.allScreens()
    local screenCount = #screens
    local primary = hs.screen.primaryScreen()
    local internalScreen = nil
    local externalScreens = {}
    for _, s in ipairs(screens) do
        local name = (s:name() or ""):lower()
        if name:find("built%-in") or name:find("internal") or name:find("color lcd") then
            internalScreen = s
        else
            table.insert(externalScreens, s)
        end
    end

    if screenCount == 3 and internalScreen and #externalScreens == 2 then
        hs.alert.show("3-monitor setup detected")
        table.insert(profileHotkeys, hs.hotkey.bind({"cmd", "shift"}, "9", function()
            local leftmost = screens[1]
            for _, s in ipairs(screens) do
                if s:frame().x < leftmost:frame().x then
                    leftmost = s
                end
            end
            local center = leftmost:frame().center
            hs.mouse.setAbsolutePosition(center)
            hs.alert.show("Mouse moved to leftmost monitor")
            -- Focus the frontmost window on the target screen
            local win = hs.window.frontmostWindow()
            if win and win:screen() == leftmost then
                win:focus()
            else
                -- Try to focus the first window on that screen
                local wins = hs.window.orderedWindows()
                for _, w in ipairs(wins) do
                    if w:screen() == leftmost then
                        w:focus()
                        break
                    end
                end
            end
        end))
        table.insert(profileHotkeys, hs.hotkey.bind({"cmd", "shift"}, "0", function()
            if #externalScreens == 0 then
                hs.alert.show("No external monitors detected", 1)
                return
            end
            local rightmost = externalScreens[1]
            for _, s in ipairs(externalScreens) do
                if s:frame().x > rightmost:frame().x then
                    rightmost = s
                end
            end
            local center = rightmost:frame().center
            hs.mouse.setAbsolutePosition(center)
            hs.alert.show("Mouse moved to rightmost external monitor")
            local win = hs.window.frontmostWindow()
            if win and win:screen() == rightmost then
                win:focus()
            else
                local wins = hs.window.orderedWindows()
                for _, w in ipairs(wins) do
                    if w:screen() == rightmost then
                        w:focus()
                        break
                    end
                end
            end
        end))
        table.insert(profileHotkeys, hs.hotkey.bind({"cmd", "shift"}, "8", function()
            if not internalScreen then
                hs.alert.show("No internal (laptop) screen detected", 1)
                return
            end
            local center = internalScreen:frame().center
            hs.mouse.setAbsolutePosition(center)
            hs.alert.show("Mouse moved to laptop (internal) screen", 1)
            local win = hs.window.frontmostWindow()
            if win and win:screen() == internalScreen then
                win:focus()
            else
                local wins = hs.window.orderedWindows()
                for _, w in ipairs(wins) do
                    if w:screen() == internalScreen then
                        w:focus()
                        break
                    end
                end
            end
        end))
    elseif screenCount == 2 and internalScreen and #externalScreens == 1 then
        hs.alert.show("1 external monitor + laptop profile active")
        table.insert(profileHotkeys, hs.hotkey.bind({"cmd", "shift"}, "9", function()
            if not internalScreen then
                hs.alert.show("No internal (laptop) screen detected", 1)
                return
            end
            local center = internalScreen:frame().center
            hs.mouse.setAbsolutePosition(center)
            hs.alert.show("Mouse moved to laptop (internal) screen", 1)
            local win = hs.window.frontmostWindow()
            if win and win:screen() == internalScreen then
                win:focus()
            else
                local wins = hs.window.orderedWindows()
                for _, w in ipairs(wins) do
                    if w:screen() == internalScreen then
                        w:focus()
                        break
                    end
                end
            end
        end))
        table.insert(profileHotkeys, hs.hotkey.bind({"cmd", "shift"}, "0", function()
            local external = externalScreens[1]
            if external then
                local center = external:frame().center
                hs.mouse.setAbsolutePosition(center)
                hs.alert.show("Mouse moved to external monitor", 1)
                local win = hs.window.frontmostWindow()
                if win and win:screen() == external then
                    win:focus()
                else
                    local wins = hs.window.orderedWindows()
                    for _, w in ipairs(wins) do
                        if w:screen() == external then
                            w:focus()
                            break
                        end
                    end
                end
            else
                hs.alert.show("No external monitor detected", 1)
            end
        end))
    elseif screenCount == 2 and not internalScreen and #externalScreens == 2 then
        hs.alert.show("2 external monitors, laptop closed profile active")
        table.insert(profileHotkeys, hs.hotkey.bind({"cmd", "shift"}, "9", function()
            local leftmost = externalScreens[1]
            for _, s in ipairs(externalScreens) do
                if s:frame().x < leftmost:frame().x then
                    leftmost = s
                end
            end
            local center = leftmost:frame().center
            hs.mouse.setAbsolutePosition(center)
            hs.alert.show("Mouse moved to leftmost monitor", 1)
            local win = hs.window.frontmostWindow()
            if win and win:screen() == leftmost then
                win:focus()
            else
                local wins = hs.window.orderedWindows()
                for _, w in ipairs(wins) do
                    if w:screen() == leftmost then
                        w:focus()
                        break
                    end
                end
            end
        end))
        table.insert(profileHotkeys, hs.hotkey.bind({"cmd", "shift"}, "0", function()
            local rightmost = externalScreens[1]
            for _, s in ipairs(externalScreens) do
                if s:frame().x > rightmost:frame().x then
                    rightmost = s
                end
            end
            local center = rightmost:frame().center
            hs.mouse.setAbsolutePosition(center)
            hs.alert.show("Mouse moved to rightmost monitor", 1)
            local win = hs.window.frontmostWindow()
            if win and win:screen() == rightmost then
                win:focus()
            else
                local wins = hs.window.orderedWindows()
                for _, w in ipairs(wins) do
                    if w:screen() == rightmost then
                        w:focus()
                        break
                    end
                end
            end
        end))
    elseif screenCount == 1 and internalScreen then
        hs.alert.show("Single monitor profile active")
        table.insert(profileHotkeys, hs.hotkey.bind({"cmd", "shift"}, "9", function()
            local center = internalScreen:frame().center
            hs.mouse.setAbsolutePosition(center)
            hs.alert.show("Mouse moved to laptop (internal) screen", 1)
        end))
    else
        hs.alert.show("Unknown monitor setup: " .. tostring(screenCount) .. " screens detected")
    end
end

-- Run once at startup
setupProfiles()

-- Force full config reload on screen changes for reliable profile switching
hs.screen.watcher.new(function()
    hs.reload()
end):start()

-- Reload Hammerspoon when display config changes (using caffeinate watcher)
hs.caffeinate.watcher.new(function(event)
    if event == hs.caffeinate.watcher.systemDidWake or
       event == hs.caffeinate.watcher.displayDidChange then
        hs.reload()
    end
end):start()
