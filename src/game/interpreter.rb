class GameInterpreter

  def initialize(controller)
    @controller = controller
    @subroutines = {}
  end

  def select(**args)
    @controller.open_select_view(args)
    wait
  end

  def status(**args)
    @controller.setup_status(args)
    true
  end

  def update_status(**args)
    @controller.update_status(args)
    true
  end

  def show_status
    @controller.open_status_view
    true
  end

  def hide_status
    @controller.close_status_view
    true
  end

  def hide_message
    @controller.hide_message
    true
  end

  def message(*args)
    args.each do |arg|
      if @controller.message_visible?
        @controller.add_message(arg)
      else
        @controller.open_message_view
        @controller.add_message(arg)
        wait
      end
      wait
    end
    true
  end

  def messages(*args)
    args.each do |arg|
      if @controller.message_visible?
        @controller.add_message(arg)
      else
        @controller.open_message_view
        @controller.add_message(arg)
        wait
      end
      wait
      @controller.newline
    end
    true
  end

  def newline
    @controller.newline
    true
  end

  def clear
    @controller.clear_message
    true
  end

  def wait
    @controller.wait
  end

  def sub(name, routine=lambda)
    @subroutines.store(name, routine) unless @subroutines[name]
    true
  end

  def call(name)
    @subroutines[name].call
  end

end
