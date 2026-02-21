-- Event Bus
-- Lightweight pub/sub system for decoupled communication between game systems.

local Class = require('lib.class')

local Event = Class('Event')

function Event:init()
    self.listeners = {} -- { event_name = { callback1, callback2, ... } }
end

--- Subscribe to an event
function Event:on(event, callback)
    if not self.listeners[event] then
        self.listeners[event] = {}
    end
    table.insert(self.listeners[event], callback)
end

--- Emit an event to all subscribers
function Event:emit(event, ...)
    local callbacks = self.listeners[event]
    if callbacks then
        for _, cb in ipairs(callbacks) do
            cb(...)
        end
    end
end

--- Unsubscribe a specific callback from an event
function Event:off(event, callback)
    local callbacks = self.listeners[event]
    if callbacks then
        for i = #callbacks, 1, -1 do
            if callbacks[i] == callback then
                table.remove(callbacks, i)
            end
        end
    end
end

--- Remove all listeners for an event (or all events if nil)
function Event:clear(event)
    if event then
        self.listeners[event] = nil
    else
        self.listeners = {}
    end
end

return Event
