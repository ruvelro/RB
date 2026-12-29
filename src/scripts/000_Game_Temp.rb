#==============================================================================
# ■ Game_Temp
#------------------------------------------------------------------------------
# 　Esta es la clase que habla de los datos temporales.
# Esta clase se llama $game_temp.
#==============================================================================

class Game_Temp
  #--------------------------------------------------------------------------
  # - Creamos las Variables...
  #--------------------------------------------------------------------------
  attr_accessor :map_bgm                  # Pantalla en Mapa (Antes de Batalla)
  attr_accessor :message_text             # Mensaje de texto
  attr_accessor :message_proc             # Devolver llamada de mensaje (Proc)
  attr_accessor :choice_start             # Elección de Linea de Comienzo
  attr_accessor :choice_max               # Elección Numero de Objetos
  attr_accessor :choice_cancel_type       # Elección de opcion si cancelas
  attr_accessor :choice_proc              # Devolver llamada de Elección (Proc)
  attr_accessor :num_input_start          # Intr. Num. de Linea de Comienzo
  attr_accessor :num_input_variable_id    # Intr. Num. de Variable de ID
  attr_accessor :num_input_digits_max     # Intr. Num. de Digitos Max.
  attr_accessor :message_window_showing   # Despliege de Ventana
  attr_accessor :common_event_id          # ID de evento comun
  attr_accessor :in_battle                # Flag si estas en la batalla
  attr_accessor :battle_calling           # Llamada de Batalla
  attr_accessor :battle_troop_id          # ID de Grupo de enemigos
  attr_accessor :battle_can_escape        # Flag de poder escapar
  attr_accessor :battle_can_lose          # Flag de poder perder
  attr_accessor :battle_proc              # Devolver llamada de Batalla (Proc)
  attr_accessor :battle_turn              # Numero de turnos en Batalla
  attr_accessor :battle_event_flags       # Realizar Flags [Evento]
  attr_accessor :battle_abort             # Flag de Aborto de Batalla
  attr_accessor :battle_main_phase        # Flag de Fase Principal
  attr_accessor :battleback_name          # Nombre del Archivo "BattleBack"
  attr_accessor :forcing_battler          # Forzar Personaje de Batalla
  attr_accessor :shop_calling             # Llamar tienda
  attr_accessor :shop_goods               # Lista del Genero en venta y compra
  attr_accessor :name_calling             # Intr. nombre de Flag de llamada
  attr_accessor :name_actor_id            # Intr. nombre de ID de personaje
  attr_accessor :name_max_char            # Intr. Num. de caracteres maximos
  attr_accessor :menu_calling             # Flag de Llamar Menu
  attr_accessor :menu_beep                # Flag de SE al abrir Menu
  attr_accessor :save_calling             # Flag de Llamar Salvar
  attr_accessor :debug_calling            # Flag de Llamar depuracion
  attr_accessor :player_transferring      # Flag de lugar de mov. de jugador
  attr_accessor :player_new_map_id        # Flag de ID de Jugador de nuevo mapa
  attr_accessor :player_new_x             # Flag de ID de jugador (Coor X)
  attr_accessor :player_new_y             # Flag de ID de jugador (Coor Y)
  attr_accessor :player_new_direction     # Flag de Direccion de jugador
  attr_accessor :transition_processing    # Flag durante proceso de transicion
  attr_accessor :transition_name          # Nombre de archivo de transicion
  attr_accessor :gameover                 # Flag de Fin del Juego
  attr_accessor :to_title                 # Flag de Titulo del Juego
  attr_accessor :last_file_index          # Nº del ultimo Archivo Guardado
  attr_accessor :debug_top_row            # Pant. de depuracion (Para guardar)
  attr_accessor :debug_index              # Pant. de depuracion (Para guardar)
  #--------------------------------------------------------------------------
  # - Inicio de Objetos...
  #--------------------------------------------------------------------------
  def initialize
    @map_bgm = nil
    @message_text = nil
    @message_proc = nil
    @choice_start = 99
    @choice_max = 0
    @choice_cancel_type = 0
    @choice_proc = nil
    @num_input_start = 99
    @num_input_variable_id = 0
    @num_input_digits_max = 0
    @message_window_showing = false
    @common_event_id = 0
    @in_battle = false
    @battle_calling = false
    @battle_troop_id = 0
    @battle_can_escape = false
    @battle_can_lose = false
    @battle_proc = nil
    @battle_turn = 0
    @battle_event_flags = {}
    @battle_abort = false
    @battle_main_phase = false
    @battleback_name = ''
    @forcing_battler = nil
    @shop_calling = false
    @shop_id = 0
    @name_calling = false
    @name_actor_id = 0
    @name_max_char = 0
    @menu_calling = false
    @menu_beep = false
    @save_calling = false
    @debug_calling = false
    @player_transferring = false
    @player_new_map_id = 0
    @player_new_x = 0
    @player_new_y = 0
    @player_new_direction = 0
    @transition_processing = false
    @transition_name = ""
    @gameover = false
    @to_title = false
    @last_file_index = 0
    @debug_top_row = 0
    @debug_index = 0
  end
end
