require_relative 'robot'

class Simulator
  # Maps single characters to method names
  INSTRUCTION_MAP = {
    'L' => :turn_left,
    'R' => :turn_right,
    'A' => :advance
  }.freeze

  # Converts a string like 'RAAL' into [:turn_right, :advance, :advance, :turn_left]
  def instructions(string)
    string.chars.map { |char| INSTRUCTION_MAP[char] }
  end

  # Sets the robot's initial state
  def place(robot, x:, y:, direction:)
    robot.at(x, y)
    robot.orient(direction)
  end

  # Delegates the movement logic to the robot's execute_instructions method
  def evaluate(robot, commands)
    robot.execute_instructions(commands)
  end
end
