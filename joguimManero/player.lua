local player =  {x = 100, y = 100,  height = 60, width = 40}

function player.load()
  
end

function player.update(dt)
  anda(600, dt)
  ficaDentro()
end

function player.draw()
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("fill", player.x, player.y, player.width, player.height, 30, 15, 10)
end

 function anda(vel, dt)
  if keyInput("d") then
      player.x = player.x + vel *dt 
  end
  if keyInput("a") then
      player.x = player.x - vel *dt
  end
  if keyInput("w") then
      player.y = player.y - vel * dt
  end
  if keyInput("s") then
      player.y = player.y + vel*dt
  end
end 
 
 function keyInput(key)
  return love.keyboard.isDown(key)
end
function ficaDentro()
  if player.x > love.graphics.getWidth() - player.width then
    player.x = love.graphics.getWidth() - player.width
  end
  if player.x < - 0 then
    player.x = 0
  end
  if player.y <= 0 then
    player.y = 0
  end
  if player.y >  love.graphics.getHeight() - player.height then
    player.y = love.graphics.getHeight() - player.height
  end
end

return player