Sons = {}
Sons.musicas = {musicaDfundo = love.audio.newSource('sfx/musga.mp3','static'), pitch = 1}
Sons.SonsArmas = {somDpistola = love.audio.newSource('sfx/tiro1.mp3', 'static')}

function Sons.load()
	Sons.musicas.musicaDfundo:setPitch(Sons.musicas.pitch)
	Sons.musicas.musicaDfundo:setVolume(0.2)
	Sons.musicas.musicaDfundo:play()
end

function Sons.update()
	if not Sons.musicas.musicaDfundo:isPlaying() then
		Sons.musicas.musicaDfundo:play()
	end
end

return Sons