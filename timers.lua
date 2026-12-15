--[[
     _   _                           _             
    | | (_)                         | |            
    | |_ _ _ __ ___   ___ _ __ ___  | |_   _  __ _ 
    | __| | '_ ` _ \ / _ \ '__/ __| | | | | |/ _` |
    | |_| | | | | | |  __/ |  \__ \_| | |_| | (_| |
     \__|_|_| |_| |_|\___|_|  |___(_)_|\__,_|\__,_|

     "I really needed a callback timer, so it does callback timers" - Luci, author of timers.lua
--]]

local timers = {
    _VERSION     = "timers.lua 0.3.0",
    _DESCRIPTION = "It does callback timers",
    _URL         = "https://github.com/LuciCodesStuff/timers.lua",
    _LICENSE     = [[
        MIT License

        Copyright (c) 2026 Luci

        Permission is hereby granted, free of charge, to any person obtaining a copy
        of this software and associated documentation files (the "Software"), to deal
        in the Software without restriction, including without limitation the rights
        to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
        copies of the Software, and to permit persons to whom the Software is
        furnished to do so, subject to the following conditions:

        The above copyright notice and this permission notice shall be included in all
        copies or substantial portions of the Software.

        THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
        IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
        FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
        AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
        LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
        OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
        SOFTWARE.
    ]],
}

local Timers    = { }
local Timers_mt = { __index = Timers }

function Timers:update( dt )
    dt = dt or 0
    return self:_set( self.clock + dt )
end

function Timers:_set( clock )
    if self.finished then
        return 1
    end
    self.clock = clock
    if self.clock >= self.duration then
        if self.repeats > 0 then
            self.clock   = self.clock - self.duration
            self.repeats = self.repeats - 1
        else
            self.clock    = self.duration
            self.finished = true
        end
        self.callback( )
    end 
    return self.clock / self.duration
end

function Timers:reset( )
    self.finished = false
    self.repeats  = self._repeats
    return self:_set( 0 )
end

function Timers:set( args )
    args = args or { }
    for k, v in pairs( args ) do
        self[ k ] = v
    end
    return self:update( )
end

function timers.new( duration, callback, repeats )
    return setmetatable(
        {
            duration = duration,
            callback = callback,
            repeats  = repeats or 0,
            _repeats = repeats or 0,
            clock    = 0,
            finished = false,
        },
        Timers_mt
    )
end

return timers