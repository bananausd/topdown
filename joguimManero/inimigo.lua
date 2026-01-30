player = require("player")
projetil = require("projetil") 
colisoes = require("colisoes")

atributos = {multiplier = 1, maxDano  = 20}
inimigo = {ponto = 0}
armazenaInimigos = {}

delayInimigo = 3
tempoAteInimigo = delayInimigo
jafoifeito = 0

maxVel = 150
function inimigo.load()
  
end

function inimigo.update(dt, numero)

  movInimigo(dt)
  InimigoAtingido()
end

function inimigo.draw()
  for i, Ninimigo in ipairs(armazenaInimigos) do
    love.graphics.setColor(0, .100, 1)
    love.graphics.circle("line", Ninimigo.x, Ninimigo.y, 15)
    love.graphics.rectangle("fill", Ninimigo.x - 21.5, Ninimigo.y -  40, 93 / 2, 11, 5, 2.5)
    love.graphics.setColor(1, 0, 0)
    love.graphics.rectangle("fill", Ninimigo.x - 20, Ninimigo.y -  40, Ninimigo.saude * 0.5, 10, 5, 2.5)
  end
end

function criaInimigo(dt)

  local vel = 50
  
    tempoAteInimigo = tempoAteInimigo - 1 * dt

    if tempoAteInimigo < 0 then
      jafoifeito = jafoifeito + 1
      tempoAteInimigo = delayInimigo
      local Ninimigo = {w = 30, h = 30, dmg = math.random(5, atributos.maxDano), timer = 3, saude = math.random(80, 100)}
      local tentativas = 0
     repeat
      Ninimigo.x = math.random(-2, 400)
      Ninimigo.y = math.random(-9, 400)
      
      

      local dx = player.x - Ninimigo.x
      local dy = player.y - Ninimigo.y
      distancia = math.sqrt(dx*dx + dy*dy)

      tentativas = tentativas + 1
  until distancia > 300 or tentativas > 50
      table.insert(armazenaInimigos, Ninimigo)
      return true
      
  end
  return false
end

function movInimigo(dt)
for i, Ninimigo in ipairs(armazenaInimigos) do
        local dx = player.x - Ninimigo.x
        local dy = player.y - Ninimigo.y
        local distancia = math.sqrt(dx*dx + dy*dy)
        if distancia ~= 0 then
            dx = dx / distancia
            dy = dy / distancia
        end
        local vel = math.random(150, maxVel)
        Ninimigo.x = Ninimigo.x + dx * vel * dt
        Ninimigo.y = Ninimigo.y + dy * vel * dt
    end
  end
  
function InimigoAtingido()
  for i = 1, #projetil.balas do
    local bala = projetil.balas[i]
    for j = 1, #armazenaInimigos do
      local Ninimigo = armazenaInimigos[j]
      if colisoes.calcDist(Ninimigo.x, bala.x, Ninimigo.y, bala.y, 15) then
        table.remove(projetil.balas, i)
        Ninimigo.saude = Ninimigo.saude - bala.dano
        if Ninimigo.saude < 1 then
          table.remove(armazenaInimigos, j)
          inimigo.ponto = inimigo.ponto + 1 * atributos.multiplier
        end
        return 
      end
    end
  end
end

inimigo.jafoifeito = jafoifeito
inimigo.criaInimigo = criaInimigo
inimigo.armazenaInimigos = armazenaInimigos
inimigo.maxVel = maxVel
return inimigo