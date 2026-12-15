# timers.lua

I needed a callback timer.

## Usage

```lua
-- Include the library
local Timers = require "timers"

-- Create a 1 second timer
-- Timers.new( duration, callback )
local timer = Timers.new( 1, function () print( "foo" ) end )

-- Update the timer, returns progress 0 to 1
-- timer:update( delta )
local result = timer:update( dt )

-- Call :update( ) at any time
-- timer:update( )
result = timer:update( )

-- Object returns 1 when complete
-- timer:update( delta )
local timers = { timer }
for i = #timers, 1, -1 do
    if timers[ i ]:update( dt ) then
        table.remove( timers, i )
    end
end

-- This timer repeats 3 times
-- Timers.new( duration, callback, repetitions )
timer = Timers.new( 60, function () print( "bar" ) end, 3 )

-- You can reset a timer
timer:reset( )

-- Modify any attribute of a callback timer, regardless of consequences or documentation
-- timer:set( arguments )
timer:set{
    duration = 96,
    callback = function () print( "foobar" ) end,
    repeats  = 9,     -- Treat as repeats left
    _repeats = 12,    -- Used by :reset( ) to reset self.repeats
    clock    = 0,
    finished = false
}

-- Have fun!
```