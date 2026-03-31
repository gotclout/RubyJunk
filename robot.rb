class Robot
  # Allow reading of the current state
  attr_reader :bearing, :coordinates

  # Define the clockwise order of directions for easy turning
  DIRECTIONS = [:north, :east, :south, :west]

  def initialize
    @coordinates = [0, 0]
    @bearing = :north
  end

  # Sets the direction the robot is facing
  def orient(direction)
    unless DIRECTIONS.include?(direction)
      raise ArgumentError, "Invalid direction. Use :north, :east, :south, or :west"
    end
    @bearing = direction
  end

  # Sets the {x, y} coordinates
  def at(x_pos, y_pos)
    @coordinates = [x_pos, y_pos]
  end

  # Rotates 90 degrees to the right
  def turn_right
    current_index = DIRECTIONS.index(@bearing)
    @bearing = DIRECTIONS[(current_index + 1) % 4]
  end

  # Rotates 90 degrees to the left
  def turn_left
    current_index = DIRECTIONS.index(@bearing)
    @bearing = DIRECTIONS[(current_index - 1) % 4]
  end

  # Moves one step forward based on current bearing
  def advance
    x, y = @coordinates
    case @bearing
    when :north then @coordinates = [x, y + 1]
    when :south then @coordinates = [x, y - 1]
    when :east  then @coordinates = [x + 1, y]
    when :west  then @coordinates = [x - 1, y]
    end
  end

  # Bonus: Method to process a string of instructions like "RAALAL"
  def execute_instructions(instructions)
    instructions.chars.each do |char|
      case char
      when 'R' then turn_right
      when 'L' then turn_left
      when 'A' then advance
      end
    end
  end
end

