class AssemblyLine
  CARS_PRODUCED_PER_HOUR = 221
  def initialize(speed)
    @speed = speed
  end

  def production_rate_per_hour
    max = @speed * CARS_PRODUCED_PER_HOUR
    if @speed <= 4
      max
    elsif @speed <= 8
      max * 0.9
    elsif @speed <=9
      max * 0.8
    else
      max * 0.77
    end
  end

  def working_items_per_minute
    (self.production_rate_per_hour() / 60).to_i
  end
end
