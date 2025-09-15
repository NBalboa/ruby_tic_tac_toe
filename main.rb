# frozen_string_literal: true

require_relative 'class/player'
require_relative 'class/game'

is_running_game = true

game = Game.new
player1 = Player.new
player2 = Player.new

is_player_1_move = true
has_player1_input_done = false
has_player2_input_done = false
total_move = 0

def ask_player_name(player, number)
  is_done = false
  until is_done
    begin
      puts "Enter player #{number} Name: "
      name = gets.strip
      if name.length > 0
        player.name = name
        if number == 1
          player.symbol = "x"
        else
          player.symbol = "o"
        end
        is_done = true
      end
    rescue StandardError => e
      puts "Error: #{e}"
      retry
    end
  end
end

def get_player_move
  is_done = false
  result = []
  until is_done
    begin
      puts 'Please enter x and y example 1,1'
      move = gets
      if move.include?(',') && move.split(',').length == 2
        result = move.split(',').map { |value |
          value.to_i
        }
        is_done = true
      end
    rescue StandardError => e
      puts "Error: #{e}"
      retry
    end
  end

  result
end

while is_running_game

  unless has_player1_input_done
    ask_player_name(player1, 1)
    has_player1_input_done = true
  end

  unless has_player2_input_done
    ask_player_name(player2, 2)
    has_player2_input_done = true
  end

  current_player = is_player_1_move ? player1 : player2
  game.draw_map
  puts "Player #{current_player.name}"
  player_move = get_player_move


  if game.valid_move?(player_move[1], player_move[0])
    game.move(current_player.symbol, player_move[1], player_move[0])

    win = game.check_win(current_player.symbol)
    if total_move > 9
      puts 'Draw'
      game.draw_map
      is_running_game = false
    end

    if win
      game.draw_map
      puts "Winner #{current_player.name}"
      is_running_game = false
    end

    is_player_1_move = !is_player_1_move
    total_move += 1
  else
    puts 'Invalid move. Please try again'
  end
end
