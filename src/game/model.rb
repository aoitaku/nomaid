class GameModel

  attr_reader :sequencer

  def initialize
    @await = true
  end

  def wait
    @await = true
    Fiber.yield
  end

  def waiting?
    !!@await
  end

  def run
    @await = false
  end

  def running?
    !@await
  end

  def sequencer=(scenario)
    @sequencer = Fiber.new(&scenario)
  end

  def on_select(selected)
    run
    sequencer.resume(selected)
  end

  def on_forward_message
    run
    sequencer.resume
  end

end
