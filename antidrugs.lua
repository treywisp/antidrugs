--[[

This is free and unencumbered software released into the public domain.

Anyone is free to copy, modify, publish, use, compile, sell, or
distribute this software, either in source code form or as a compiled
binary, for any purpose, commercial or non-commercial, and by any
means.

In jurisdictions that recognize copyright laws, the author or authors
of this software dedicate any and all copyright interest in the
software to the public domain. We make this dedication for the benefit
of the public at large and to the detriment of our heirs and
successors. We intend this dedication to be an overt act of
relinquishment in perpetuity of all present and future rights to this
software under copyright law.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
IN NO EVENT SHALL THE AUTHORS BE LIABLE FOR ANY CLAIM, DAMAGES OR
OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
OTHER DEALINGS IN THE SOFTWARE.

For more information, please refer to <https://unlicense.org>

]]

script_name('antidrugs')
script_author('treywisp')

local sampev = require('samp.events')
local inicfg = require('inicfg')

local settingsSource = 'nodrugs.ini'
local settingsScript = inicfg.load({
    settings = {
        isActive = true,
    }}, settingsSource)
inicfg.save(settingsScript, settingsSource)

local isActive = settingsScript.settings.isActive

function main()
    if not isSampLoaded() or not isSampfuncsLoaded() then return end
    while not isSampAvailable() do wait(100) end

    userNotification('Скрипт был успешно загружен. Для'..((isActive and ' выключения' or ' включения'))..' используйте команду - /antidrugs')

    sampRegisterChatCommand('antidrugs', function()
        isActive = not isActive
        userNotification('Режим спортика был успешно '..(isActive and '{A7FC00}активирован{ffffff}. Теперь ни одна травка Вас не возьмет' or '{FF0000}деактивирован{ffffff}. Теперь Вы - злоебучий наркоман'))
        settingsScript.settings.isActive = isActive
        inicfg.save(settingsScript, settingsSource)
    end)

end

function sampev.onApplyPlayerAnimation(id, _, animName)
    if isActive and id == select(2, sampGetPlayerIdByCharHandle(PLAYER_PED)) then
        if animName == 'crckdeth1' or animName == 'crckdeth3' or animName == 'crckidle3' or animName == 'EAT_Burger' then
            return false
        end
    end
end

function userNotification(userNotificationText)
    sampAddChatMessage("[antidrugs] {FFFFFF}"..userNotificationText, 0x7442C8)
end