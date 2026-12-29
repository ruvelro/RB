#!/usr/bin/env ruby
# Fase 3: fallos que rompen la partida (docs/AUDITORIA.md, sección 3).
require_relative '../migrations_lib'
include Mig

log = []

maps do |id, m|
  m['events'].each do |eid, ev|
    where = format('Map%03d/EV%03d', id, eid)
    ev['pages'].each_with_index do |pg, i|
      codes = pg['list'].map { |c| c['code'] }

      # 3.2 Un combate que termina en «Borrar evento» se repite al recargar el mapa.
      #     Pasa a interruptor local A + página vacía.
      if codes.include?(301) && codes.include?(116) && !codes.include?(123)
        raise "#{where}: ya usa el interruptor local A" if ev['pages'].any? { |p| p['condition']['self_switch_valid'] }
        replace_code(pg['list'], 116, SELF_ON.())
        ev['pages'] << blank_page(pg, self_switch: 'A')
        log << "#{where}: combate permanente (interruptor local A)"
      end

      # Menor: mariposas y pájaros con «Inicio automático» y lista vacía.
      if pg['trigger'] == 3 && pg['list'].size <= 1
        pg['trigger'] = 0
        log << "#{where}/p#{i + 1}: inicio automático vacío -> pulsar aceptar"
      end
    end
  end

  case id
  when 57
    # 3.1 La escalera de la planta 17 llevaba a Xon (Map020). Va a la planta final,
    #     al mismo punto que la corneja.
    stairs = page(m, 2, 1)['list'].find { |c| c['code'] == 201 }
    crow = page(m, 22, 1)['list'].find { |c| c['code'] == 201 }
    raise 'Map057/EV002 no es lo esperado' unless stairs['parameters'][1] == 20 && crow['parameters'][1] == 58
    stairs['parameters'] = deep(crow['parameters'])
    log << 'Map057/EV002: la escalera lleva a la planta final'
  when 36
    # 3.3 Las bichas especiales desaparecían según el total de bichas, no según cuál había caído.
    [4, 5, 6].each do |eid|
      ev = event(m, eid)
      p1, p2 = ev['pages']
      raise "Map036/EV#{eid} no es lo esperado" unless p2['condition']['variable_valid'] && p2['condition']['variable_id'] == 2
      p1['list'].insert(-2, SELF_ON.())
      p2['condition'].merge!('variable_valid' => false, 'self_switch_valid' => true, 'self_switch_ch' => 'A')
      log << "Map036/EV00#{eid}: desaparece al caer ella, no por el contador"
    end
  when 27
    # 3.4 La cueva de fuego desactivaba el guardado y no lo devolvía al salir.
    insert_before(page(m, 2, 1)['list'], 201, cmd(134, 0, 1))
    log << 'Map027/EV002: reactiva el guardado al salir de la cueva de fuego'
  when 43, 46, 51
    # 3.5 Los tres cristales de la torre compartían el interruptor 41.
    m['events'].each do |eid, ev|
      p1, p2 = ev['pages']
      next unless p2 && p1['list'].any? { |c| c['code'] == 121 && c['parameters'][0, 2] == [41, 41] }
      replace_code(p1['list'], 121, SELF_ON.())
      p2['condition'].merge!('switch1_valid' => false, 'self_switch_valid' => true, 'self_switch_ch' => 'A')
      log << format('Map%03d/EV%03d: cristal con su propia oportunidad', id, eid)
    end
  when 37
    # Menor: curaban y cobraban 500 sin comprobar que los tuvieras.
    [6, 7, 8, 9].each do |eid|
      list = page(m, eid, 1)['list']
      a = list.index { |c| c['code'] == 402 && c['parameters'][0] == 0 } or raise "Map037/EV#{eid}: sin opción Sí"
      b = list.index { |c| c['code'] == 402 && c['parameters'][0] == 1 }
      ind = list[a]['indent'] + 1
      body = list[(a + 1)...(b - 1)]
      raise "Map037/EV#{eid}: no cobra 500" unless body.any? { |c| c['code'] == 125 && c['parameters'] == [1, 0, 500] }
      body.each { |c| c['indent'] += 1 }
      list[(a + 1)...(b - 1)] = [cmd(111, ind, 7, 500, 0), *body, cmd(0, ind + 1), cmd(411, ind),
                                 *text(ind + 1, 'No tienes dinero.'), cmd(0, ind + 1), cmd(412, ind)]
      log << "Map037/EV00#{eid}: comprueba que tengas 500 antes de curar"
    end
  when 7
    # Menor: la escena de la reunión solo arrancaba mirando a la izquierda y pulsando aceptar.
    pg = page(m, 10, 1)
    list = pg['list']
    raise 'Map007/EV010 no es lo esperado' unless list[0]['code'] == 111 && list[0]['parameters'] == [6, -1, 4]
    e = list.index { |c| c['code'] == 411 && c['indent'] == 0 }
    body = list[1...(e - 1)].each { |c| c['indent'] -= 1 }
    pg['list'] = [*body, cmd(0)]
    pg['trigger'] = 1
    log << 'Map007/EV010: la reunión arranca al pisar la casilla'
  when 42
    # Menor: la página 2 (inicio automático) no tenía salida y la 1 se borraba antes de llegar a ella.
    ev = event(m, 6)
    p1, p2 = ev['pages']
    replace_code(p1['list'], 116)
    i = p1['list'].index { |c| c['code'] == 101 && c['parameters'][0] == 'Uno menos.' } or raise 'Map042/EV006: sin «Uno menos.»'
    p1['list'].insert(i + 1, cmd(123, p1['list'][i]['indent'], 'A', 0))
    p2['list'].insert(-2, SELF_ON.())
    ev['pages'] << blank_page(p1, self_switch: 'A')
    log << 'Map042/EV006: el botón se resuelve una sola vez'
  end
end

puts log
