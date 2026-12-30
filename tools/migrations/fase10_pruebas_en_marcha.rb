#!/usr/bin/env ruby
# Fase 10: fallos encontrados al ejecutar el juego con mkxp-z (ver docs/PRUEBAS.md).
require_relative '../migrations_lib'
include Mig

# Tropa 33 «Cura raro»: tenía un evento de batalla vacío con condición «turno 0» y
# frecuencia «momento». Se relanzaba sin parar y el combate no avanzaba nunca.
# Ningún mapa usa esta tropa; se desactiva la condición.
troops = GameData.load('Troops')
pg = troops[33]['pages'][0]
if pg['condition']['turn_valid'] # (la migración se puede repetir)
  raise 'tropa 33: la página ya no es la esperada' unless pg['span'] == 2 && pg['list'].size == 1
  pg['condition']['turn_valid'] = false
  pg['span'] = 0
  GameData.save('Troops', troops)
end

# Tres frases que la fase 4 dejó mutiladas: los «…» de la tabla de correcciones se
# copiaron tal cual y se comieron palabras del original.
def fix_lines(list, first, old, new)
  # Ya aplicado: la frase nueva está en la página, aunque fases posteriores la hayan
  # repartido en otras líneas o le hayan puesto delante quién habla.
  said = list.select { |c| [101, 401].include?(c['code']) }.map { |c| c['parameters'][0] }.join(' ')
  return if said.include?(new.join(' '))
  i = list.index { |c| c['parameters'][0] == first } or raise "no encuentro «#{first}»"
  got = list[i, old.size].map { |c| c['parameters'][0] }
  raise "esperaba #{old.inspect}, hay #{got.inspect}" unless got == old
  raise 'una línea pasa de 30 caracteres' if new.any? { |l| l.size > 30 }
  raise 'más de cuatro líneas' if new.size > 4
  list[i, old.size] = text(list[i]['indent'], *new)
end
maps(3) do |_, m|
  fix_lines(page(m, 3, 1)['list'], 'Tomoko: Estás en Cobos. ¿Te',
            ['Tomoko: Estás en Cobos. ¿Te', 'cuento un secreto? Tengo', '…quemar este pueblo. ¿Te', 'apuntas?'],
            ['Tomoko: Estás en Cobos. ¿Te', 'cuento un secreto? Tengo', 'planeado quemar este pueblo.', '¿Te apuntas?'])
end
maps(10) do |_, m|
  fix_lines(page(m, 5, 2)['list'], 'Velisa: Lo siento,',
            ['Velisa: Lo siento,', '…enfadadas contigo, mejor que', 'no vuelvas a Cobos.'],
            ['Velisa: Lo siento, las', 'bichas están enfadadas', 'contigo, mejor que no vuelvas', 'a Cobos.'])
end
maps(60) do |_, m|
  fix_lines(page(m, 3, 1)['list'], 'SERÁS CABRÓN, TE DIGO QUE',
            ['SERÁS CABRÓN, TE DIGO QUE', '…SUPERIOR A TI, NO ME PUEDES', 'HACER NADA Y PARA QUE VEAS MI', 'INFINITO PODER TE'],
            ['SERÁS CABRÓN, TE DIGO QUE SOY', 'UN SER SUPERIOR A TI, NO ME', 'PUEDES HACER NADA Y PARA QUE', 'VEAS MI INFINITO PODER TE'])
end
