local estetica = {}

imagens = { loja = love.graphics.newImage('vfx/imgs/loja.png')}

Aloja = false
onda = require("onda")
projetil = require("projetil")
inimigo = require("inimigo")
Sons = require("efeitosSonoros")
fonte1 = love.graphics.newFont('vfx/fonts/font1.otf', escala)
preco1 = 15
preco2 = 10
preco3 = 30

function estetica.load()
  love.graphics.setFont(fonte1, 5)
end

function estetica.update()  
  --loja()
end

function estetica.draw()
  if Aloja then
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(imagens.loja, love.graphics.getWidth() - 150, love.graphics.getHeight() - 200, 0, 0.7, 0.7, 200, 200)
    love.graphics.setColor(0, 0, 0)
    love.graphics.print(preco1, love.graphics.getWidth() / 2 + 240, love.graphics.getHeight() - 270, 0, 0.7, 0.7)
    love.graphics.print(preco2, love.graphics.getWidth() / 2 + 242, love.graphics.getHeight() - 193, 0, 0.7, 0.7)
    love.graphics.print(preco3, love.graphics.getWidth() / 2 + 242, love.graphics.getHeight() - 111, 0, 0.7, 0.7)
   -- love.graphics.print("$$", love.graphics.getWidth() / 2 + 100 + 140, love.graphics.getHeight() / 2 + 200, 0, 1, 1) --multiplier
   -- love.graphics.print("$$", love.graphics.getWidth() / 2 + 120 + 140, love.graphics.getHeight() / 2 + 100, 0, 1, 1) --menos tempo
   -- love.graphics.print("menos tempo", love.graphics.getWidth() / 2 - 10 + 140, love.graphics.getHeight() / 2 + 100, 0, 1, 1)
  end
  love.graphics.setBackgroundColor(.107, 1, .5, 0.929)
  love.graphics.setColor(0, 0, 0)
  love.graphics.print("ondas:", 10, 40, 0,2, 2)
  love.graphics.print(onda.numberOf + 1, 130, 40, 0,2, 2)
end

function love.keypressed(key, scancode, isrepeat)
  if key == "p" and not Aloja then
    print("true")
    Aloja = true
  else if key == "p" and Aloja then
    print("false")
    Aloja = false
   end
  end
   if key == "3" and inimigo.ponto >= preco3 and Aloja and projetil.stats.dano < 500 then
    projetil.stats.dano = projetil.stats.dano + 25
    inimigo.ponto = inimigo.ponto - preco3
    preco3 = preco3 + 10
  end
  if key == "2" and inimigo.ponto >= preco2 and Aloja and projetil.tempate > 0.1 then
    projetil.tempate = projetil.tempate -0.01
      inimigo.ponto = inimigo.ponto - preco2
      preco2 = preco2 + 5
  end
  if key == "1" and inimigo.ponto >= preco1 and Aloja then
    inimigo.ponto = inimigo.ponto - preco1
    atributos.multiplier = atributos.multiplier + 1
    preco1 = preco1 + 5
  end
end

function loja()

    if love.keyboard.isDown("1") and inimigo.ponto >= preco1 and Aloja then
      inimigo.ponto = inimigo.ponto - preco1
      atributos.multiplier = atributos.multiplier + 1
      preco1 = preco1 + 5
      print("comprou")
    end
    if love.keyboard.isDown("2") and inimigo.ponto >= preco2 and Aloja and projetil.tempate > 0.1 then
      projetil.tempate = projetil.tempate -0.01
      inimigo.ponto = inimigo.ponto - preco2
      preco2 = preco2 + 5
      print("comprou")
  end
  if love.keyboard.isDown("3") and inimigo.ponto >= preco3 and Aloja and projetil.stats.dano < 500 then
    projetil.stats.dano = projetil.stats.dano + 25
    inimigo.ponto = inimigo.ponto - preco3
    preco3 = preco3 + 10
  end
end



estetica.Aloja = Aloja
return estetica