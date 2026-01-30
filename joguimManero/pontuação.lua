colisao = require("colisoes")
projetil = require("projetil")
player = require("player")
inimigo = require("inimigo")

pontuacao  = {ponto = 0, vida = 90}

escala = 24
fonte1 = love.graphics.newFont('vfx/fonts/font1.otf', escala)

delayTimer = 3
timer = delayTimer

function pontuacao.load()
    love.graphics.setFont(fonte1)
end

function pontuacao.update(dt)
  pontuacao.dano(dt)
  if pontuacao.vida <= 0 then
    love.event.quit()
    end
end
function pontuacao.draw()
  love.graphics.setColor(0, 0, 0)
  love.graphics.print(inimigo.ponto, player.x + 15, player.y + 15,0)
  love.graphics.setColor(0, 0, 0)
  love.graphics.rectangle("fill", player.x - 21.5, player.y -  40, 93, 11, 5, 2.5)
  love.graphics.setColor(1, 0, 0)
  love.graphics.rectangle("fill", player.x - 20, player.y -  40, pontuacao.vida, 10, 5, 2.5)
end

function pontuacao.dano(dt)
    for i = 1, #inimigo.armazenaInimigos do
        local Ninimigo = inimigo.armazenaInimigos[i]
        Ninimigo.timer = Ninimigo.timer - (1 * dt)
        if colisao.calcDist(player.x, Ninimigo.x, player.y, Ninimigo.y, 15) and Ninimigo.timer <= 0 then
            pontuacao.vida = pontuacao.vida - Ninimigo.dmg
            Ninimigo.timer = delayTimer
        end
    end
end

return pontuacao
