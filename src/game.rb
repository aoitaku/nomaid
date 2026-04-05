require_relative "game/model"
require_relative "game/view"
require_relative "game/controller"
require_relative "game/interpreter"

class Game

  def initialize(controller, script)
    scenario = self.class.load_script(script)
    controller.model.sequencer = -> do
      verbose, $VERBOSE = $VERBOSE, nil
      GameInterpreter.new(controller).instance_exec(&scenario)
      $VERBOSE = verbose
    end
    @controller = controller
  end

  def self.load_script(script)
    eval(<<-EOD, binding, script)
      proc do
        #{File.read(script, encoding: 'utf-8')}
      end
    EOD
  end

  def run
    @controller.model.run
    @controller.model.sequencer.resume
    Window.loop do
      @controller.update
      @controller.draw
    end
  end

end
