# timers.lua

I needed a callback timer.

## Usage

```lua
-- Include the library
local Timers = require "timers"

-- Create a 1 second timer
-- Timers.new( duration, callback )
local timer = Timers.new( 1, function () print( "foo" ) end )

-- Update the timer, returns percent complete as a decimal
local result = timer:update( dt )

-- Object returns 1 when complete
if timer:update( ) then
    timer = nil
end

-- This timer repeats 3 timers
-- Timers.new( duration, callback, repetitions )
local repeatingTimer = Timers.new( 60, function () print( "bar") end, 3 )

-- You can reset a timer
timer:reset()

-- Have fun!
```