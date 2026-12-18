# Roblox Anti-Cheat Methods

-  A repo meant to help with anti-cheats. I am not faulty if these checks false positive. \n
-  Code Example from Memory (category):

```lua
local Before = gcinfo()

for i = 1, 100 do 
   game:IsA("DataModel")
end

local After = gcinfo()
local Result = After - Before

if Result > 50 then
    print("metamethod hook (__namecall)")
end
```

--- 

## Categories

* > Memory - holds detections involving memory (such as gcinfo(), etc)
* > Timing - holds detections involing timing (such as measuring with tick(), or weak tables.
* > Other - holds detections involving other stuff (such as executor detections and etc)
