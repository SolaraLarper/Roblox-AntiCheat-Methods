# Roblox Anti-Cheat Methods

> A repo meant to help with anti-cheats. I am not faulty if these checks false positive.
> Code Example from Memory (category):

```lua
local Before = gcinfo()

for i = 1, 100 do 
   game:IsA("DataModel")
end

local After = gcinfo()
local Result = After - Before

if Result > 50 then
    print("metamethod hook (__namecall)
end
```
