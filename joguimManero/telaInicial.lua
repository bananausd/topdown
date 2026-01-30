telaInicial = {jogando = false}

function telaInicial.load()
	
end

function telaInicial.update()
	if love.keyboard.isDown("space") then
		telaInicial.jogando = true
	end
end

function telaInicial.draw()
	if not telaInicial.jogando then
		love.graphics.rectangle("fill", 0, 0, 0, 10000, 10000)
	end
end

return telaInicial