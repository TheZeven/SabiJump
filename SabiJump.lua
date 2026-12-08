_addon.name = 'SabiJump'
_addon.author = 'Taink'
_addon.version = '1.0.0'
_addon.commands = {'sabijump', 'sj'}

-- Calls Sabi out every time he uses Super Jump.

local config = require('config')

local defaults = {
    target = 'Sabishii',   -- character name to watch
    nickname = 'Sabi',     -- what the lines call him
    mode = 'party',        -- party | echo | say | linkshell
    cooldown = 30,         -- seconds between call-outs
}

local settings = config.load(defaults)

local SUPER_JUMP = 68 -- res/job_abilities.lua

-- {n} is replaced with the nickname.
local lines = {
    "{n} off to get some cigarettes, said he'll be back.",
    "{n} jumpin' to conclusions again.",
    "{n} hates songs.",
    "Oh good, {n}'s leaving. Again. Shocking. Truly.",
    "{n} said 'hold my beer' and then just... left.",
    "Bold strategy, {n}. Let's see if it pays off. (It won't.)",
    "{n} has entered his villain era: ghosting the tank.",
    "Wow {n}, real brave. Truly the hero we deserve.",
    "{n} going up for a smoke break. Don't wait up, bro.",
    "{n} pulled an Irish goodbye. Vertically.",
    "{n} doesn't have commitment issues. He has jump issues.",
    "Bro hit the jump like it owed him money.",
    "{n} said 'not my problem' in the most dramatic way possible.",
    "Somewhere a tank just sighed. Thanks, {n}.",
    "{n} out here doing parkour on our feelings.",
    "Nice dodge {n}. The mob wasn't even looking at you, champ.",
    "{n}'s aggro management plan: just leave. Genius. Nobel prize.",
    "{n} bounced like a rubber check.",
    "Real men hold hate. {n} holds a frequent flyer card.",
    "{n} has left the building. Elvis would be proud.",
    "That's not a jump, that's a lifestyle choice, {n}.",
    "{n} going full send. Straight up. Away from responsibility.",
    "Imagine paying a sub to avoid playing the game. Couldn't be {n}.",
    "{n} speedrunning 'not my fault'.",
    "Tank: *exists*. {n}: 'I'm out.'",
    "Dude really pulled the 'brb' IRL edition.",
    "{n} going to the store for milk. See you in 20 years, buddy.",
}

local outputs = {
    party = 'input /p ',
    say = 'input /s ',
    linkshell = 'input /l ',
}

local last_index = nil
local last_time = 0

local function pick_line()
    local i
    repeat
        i = math.random(#lines)
    until #lines < 2 or i ~= last_index
    last_index = i
    return (lines[i]:gsub('{n}', settings.nickname))
end

local function announce(line)
    local prefix = outputs[settings.mode]
    if prefix then
        windower.send_command(prefix .. line)
    else
        windower.add_to_chat(207, '[SabiJump] ' .. line)
    end
end

windower.register_event('action', function(act)
    if act.category ~= 6 or act.param ~= SUPER_JUMP then return end
    local actor = windower.ffxi.get_mob_by_id(act.actor_id)
    if not actor or actor.name:lower() ~= settings.target:lower() then return end
    if os.time() - last_time < settings.cooldown and last_time > 0 then return end
    last_time = os.time()
    announce(pick_line())
end)

windower.register_event('addon command', function(cmd, ...)
    cmd = (cmd or 'help'):lower()
    local args = {...}
    if cmd == 'test' then
        windower.add_to_chat(207, '[SabiJump] (test) ' .. pick_line())
    elseif cmd == 'mode' and args[1] then
        local m = args[1]:lower()
        if outputs[m] or m == 'echo' then
            settings.mode = m
            settings:save('all')
            windower.add_to_chat(207, '[SabiJump] Mode: ' .. m)
        else
            windower.add_to_chat(207, '[SabiJump] Modes: party, echo, say, linkshell')
        end
    elseif cmd == 'target' and args[1] then
        settings.target = args[1]
        settings:save('all')
        windower.add_to_chat(207, '[SabiJump] Watching: ' .. args[1])
    elseif cmd == 'nick' and args[1] then
        settings.nickname = table.concat(args, ' ')
        settings:save('all')
        windower.add_to_chat(207, '[SabiJump] Calling him: ' .. settings.nickname)
    else
        windower.add_to_chat(207, ('[SabiJump] Watching %s (%s), mode %s.'):format(settings.target, settings.nickname, settings.mode))
        windower.add_to_chat(207, '  //sj test | //sj mode party|echo|say|linkshell | //sj target <name> | //sj nick <name>')
    end
end)

math.randomseed(os.time())
