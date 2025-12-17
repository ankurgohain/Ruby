#!usr/bin/env ruby

class Shapes
  attr_accessor :sides, :name

  def initialize(sides=0, name="user")
    @sides = sides
    @name = name
  end

  def checkShape
    case @sides
    when 0 
      puts "Circle"
    when 1
      puts "Line"
    when 2
      puts "Not a shape"
    when 3
      puts "triangle"
    end 
  end 

  def greet
    puts "Goodbye #{@name}"
  end
end 

if __FILE__==$0
  print "Enter number of sides and name"
  side, name = gets.chomp.to_i, gets.chomp.to_s
  s = Shapes.new()
  s.sides = side
  s.name = name
  s.checkShape
  s.greet
end