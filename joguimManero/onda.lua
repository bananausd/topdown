inimigo = require("inimigo")
Sons = require("efeitosSonoros")

onda = {numberOf = 0, numeroIni = 5}
escolheCompra = false
function onda.load()
	
end

function onda.update(dt)
	spawn(dt)
	mag()
end

function spawn(dt)
	if inimigo.jafoifeito < onda.numeroIni then
		if inimigo.criaInimigo(dt) then
			inimigo.jafoifeito = inimigo.jafoifeito + 1
		end
	end	
end

function mag()
	if #inimigo.armazenaInimigos < 1 and inimigo.jafoifeito == onda.numeroIni then
		inimigo.jafoifeito = 0
		Sons.musicas.pitch = Sons.musicas.pitch + 0.005
		atributos.maxDano = atributos.maxDano + 5
		inimigo.maxVel = inimigo.maxVel + onda.numberOf  + 5
		onda.numeroIni = onda.numeroIni + math.random(1, 3)
		onda.numberOf = wave.numberOf + 1
	end
end

return onda
