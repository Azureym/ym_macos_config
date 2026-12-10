local hotkey = require "hs.hotkey"
local grid = require "hs.grid"
local window = require "hs.window"
local application = require "hs.application"
local appfinder = require "hs.appfinder"
local fnutils = require "hs.fnutils"

grid.setMargins({0, 0})

applist = {
    {shortcut = 'I',appname = 'IntelliJ IDEA'},
    {shortcut = 'H',appname = 'Google Chrome'},
    {shortcut = 'T',appname = 'Microsoft To Do'},
    {shortcut = 'K',appname = 'Telegram Desktop'},
    {shortcut = 'D',appname = 'Finder'},
    {shortcut = 'J',appname = 'GoLand'},
    {shortcut = 'X',appname = 'KeePassX'},
    {shortcut = 'V',appname = 'Visual Studio Code'},
    {shortcut = 'C',appname = 'Cursor'}
}

fnutils.each(applist, function(entry)
    hotkey.bind({'ctrl', 'alt'}, entry.shortcut, entry.appname, function()
        -- application.launchOrFocus(entry.appname)
        toggle_application(entry.appname)
    end)
end)

-- Toggle an application between being the frontmost app, and being hidden
function toggle_application(_app)
    local app = hs.appfinder.appFromName(_app)
    print(app)
    if app == nil then
        application.launchOrFocus(_app)
        return
    end
    local mainwin = app:mainWindow()
    if mainwin then
        if mainwin == window.focusedWindow() then
            mainwin:application():hide()
        else
            mainwin:application():activate(true)
            mainwin:application():unhide()
            mainwin:focus()
        end
    end
end
