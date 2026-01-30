player = require("player")
flipaX = 1
flipaY = 1
local arma = {}
statsArma = {x = player.x, Y = player.y, ang = 0, mudaY = 20, mudaX = 8}
cabeca = love.graphics.newImage("cabeca.png")


larguraTela = love.graphics.getWidth()


function arma.load()
  love.mouse.setVisible(false)
end

function arma.update(dt)
   mouseX = love.mouse.getX()
   mouseY = love.mouse.getY()
  atualizaStats(mouseX, mouseY, dt)
  detectaEflipa()
end
function arma.draw()
  
  love.graphics.push()
  love.graphics.translate(statsArma.x + statsArma.mudaX, statsArma.y - statsArma.mudaY )
  love.graphics.rotate(statsArma.ang)
  love.graphics.setColor(1, 0, 0)
  love.graphics.rectangle("line",-2, -5, 40, 10)
  love.graphics.pop()
  love.graphics.setColor(1, 0 ,0)
  love.graphics.circle("line", mouseX, mouseY, 6)
  love.graphics.push()
  love.graphics.translate(statsArma.x, statsArma.y - 45)
  love.graphics.rotate(statsArma.ang)
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(cabeca, 0, 0, 0, -flipaX, flipaY, 15, 15)
  love.graphics.pop()
end


function atualizaStats(mx, my)
 
  statsArma.x = player.x + player.width / 2
  statsArma.y = player.y + player.height  / 2
  statsArma.ang = math.atan2(my - statsArma.y, mx - statsArma.x)
end

function detectaEflipa()
    if mouseX < player.x + player.width / 2  then
      flipaX = -1
      flipaY = -1
    else
      flipaY = 1
      flipaX = -1
    end
end
return arma