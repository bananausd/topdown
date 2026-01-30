  player = require("player")
  arma = require("arma")
  projetil = require("projetil")
  estetica = require("estetica")
  inimigo = require("inimigo")
  ponto = require("pontuação")
  wave = require("onda")
  Sons = require("efeitosSonoros")
  telaInicial = require("telaInicial")

function love.load()
    player.load()
    arma.load()
    projetil.load()
    inimigo.load()
    pontuacao.load()
    Sons.load()
end

function love.update(dt)
   -- if telaInicial.jogando then
    pontuacao.update(dt)
    player.update(dt)
    arma.update(dt)
    projetil.update(dt)
    inimigo.update(dt)
    onda.update(dt)
    estetica.update()
    Sons.update()
  --  end
end

function love.draw()
  inimigo.draw()
  player.draw()
  arma.draw()
  projetil.draw()
  pontuacao.draw()
  estetica.draw()
end