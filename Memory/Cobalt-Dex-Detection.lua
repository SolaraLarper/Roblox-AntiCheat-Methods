-- made by @n0thingsnew on discord

while task.wait(1) do 
  local a = gcinfo()
  
  task.wait() -- wait a few seconds
  
  local b = gcinfo()

    if b - a > 7000 then
        print("cobalt/dex was executed or any heavy script")
    end
end
