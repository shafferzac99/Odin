class GoodBoy
  def initialize(name)
    @name = name
  end

  attr_accessor :name # getter and setter methods shorthand

  def speak
    puts @name + " says ARF!"
  end

  puts self
end

sparky = GoodBoy.new("Sparky")

class MyCar
  attr_accessor :color
  attr_reader :model

  def initialize(year, model, color)
    @year = year 
    @model = model 
    @color = color 
    @speed = 0
  end

  def speed_up(accelleration)
    @speed += accelleration
  end

  def brake
    @speed = 0
  end

  def spray_paint(color)
    self.color = color
    puts "Your car is now the color " + color
  end
end