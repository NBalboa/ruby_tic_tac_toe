# frozen_string_literal: true

# Game logic
class Game
  attr_accessor :map

  def initialize
    self.map = Array.new(3) { Array.new(3, '_') }
  end

  def valid_move?(x, y)
    self.map[y - 1][x - 1] == '_'
  end

  def move(symbol, x, y)
    self.map[y - 1][x - 1] = symbol
  end

  def draw_map
    self.map.each_with_index { |row, row_idx|
      row.map.each_with_index { |_column, coloumn_idx|
        print "|#{self.map[row_idx][coloumn_idx]}| ";
      }
      print "\n"
    }
  end

  def check_win(symbol)
    win = false
    map = self.map
    map.each_with_index { |_, idx|
      # check row
      if map[idx][0] == symbol && map[idx][1] == symbol && map[idx][2] == symbol
        win = true
      end

      # check column
      if map[0][idx] == symbol && map[1][idx] == symbol && map[2][idx] == symbol
        win = true
      end
      win
    }

    if map[0][0] == symbol && map[1][1] == symbol && map[2][2] == symbol
      win = true
    end

    if map[0][2] == symbol && map[1][1] == symbol && map[2][0]== symbol
      win = true
    end
    win
  end
end