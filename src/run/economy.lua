-- Economy
-- Currency system — earn money from frames, spend in the Pro Shop, interest on savings.

local Class = require('lib.class')

local Economy = Class('Economy')

Economy.STARTING_MONEY = 50
Economy.INTEREST_RATE = 0.1 -- 10% interest on savings (max $5 per round)
Economy.MAX_INTEREST = 5

function Economy:init()
    self.money = Economy.STARTING_MONEY
end

function Economy:earn(amount)
    self.money = self.money + amount
    print('[Economy] Earned $' .. amount .. ' (total: $' .. self.money .. ')')
end

function Economy:spend(amount)
    if amount > self.money then
        return false
    end
    self.money = self.money - amount
    print('[Economy] Spent $' .. amount .. ' (remaining: $' .. self.money .. ')')
    return true
end

function Economy:can_afford(amount)
    return self.money >= amount
end

function Economy:apply_interest()
    local interest = math.min(
        math.floor(self.money * Economy.INTEREST_RATE),
        Economy.MAX_INTEREST
    )
    self.money = self.money + interest
    print('[Economy] Interest: +$' .. interest .. ' (total: $' .. self.money .. ')')
    return interest
end

function Economy:reset()
    self.money = Economy.STARTING_MONEY
end

return Economy
