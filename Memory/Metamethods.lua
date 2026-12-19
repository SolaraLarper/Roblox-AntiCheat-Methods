-- __index
-- run in a while loop

local Before = gcinfo()
local Part = Instance.new("Part") 

for _ = 1, 1000 do
		local _ = Part.Anchored
end

local After = gcinfo() 
local Result = After - Before 

if Result > 50 then 
   print("__index hook")
end 

-- __newindex

local Before = gcinfo()
local Part = Instance.new("Part") 

for _ = 1, 1000 do
		Part.Anchored = Part.Anchored
end

local After = gcinfo() 
local Result = After - Before 

if Result > 50 then 
   print("__newindex hook")
end 

-- __namecall

local Before = gcinfo()

for _ = 1, 1000 do
		game:IsA("DataModel")
end

local After = gcinfo() 
local Result = After - Before 

if Result > 50 then 
   print("__namecall hook")
end 
