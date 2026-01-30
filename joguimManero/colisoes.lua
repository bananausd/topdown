colisao = {}

function colisao.calcDist(x1, x2, y1, y2, raio)
  dist = math.sqrt((x1 -x2)^2 + (y1 - y2)^2)
  return dist < raio
end

return colisao