arma = require("arma")
Sons = require("efeitosSonoros")
mouseY = love.mouse.getY()
mouseX = love.mouse.getX()
Wtela = love.graphics.getWidth()
Htela = love.graphics.getHeight()
local projetil = {}
projetil.balas = {}
projetil.tempate = .6
projetil.stats = {dano = 25}


delayDisparo = projetil.tempate
function projetil.load()
  
end

function projetil.update(dt)
  dispara(dt)
  movBala(dt)
end

function projetil.draw()
  for i, bala in ipairs(projetil.balas) do
    love.graphics.setColor(0, 0, 0)
    love.graphics.circle("line", bala.x, bala.y, 2)
  end
  love.graphics.print(projetil.tempate, 50, 80, 0, 3)
end

function dispara(dt)
  local rapid = 900
  delayDisparo = delayDisparo - dt
    if love.mouse.isDown(1) and delayDisparo < 0 then
      love.audio.stop(Sons.SonsArmas.somDpistola)
      love.audio.play(Sons.SonsArmas.somDpistola)
      delayDisparo = projetil.tempate
        local distX  = mouseX -statsArma.x
        local distY  = mouseY -statsArma.y
  
      local disRota = math.sqrt(distX * distX + distY * distY)
      distX = distX / disRota
      distY = distY / disRota
      local bala = {x = statsArma.x + statsArma.mudaX, y =statsArma.y - statsArma.mudaY, velY = distY * rapid, velX = distX * rapid, dano = projetil.stats.dano}      
        table.insert(projetil.balas, bala)
  end
end
function movBala(dt)
  for i, bala in ipairs(projetil.balas) do
    bala.x = bala.x + bala.velX * dt
    bala.y = bala.y + bala.velY * dt
  end
end

return projetil