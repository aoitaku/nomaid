require_relative "core/controller"

class GameController < Controller::Base

  include Controller::MouseUI

  def initialize(model, view)
    super
    view, model = self.view, self.model
    view.add_event_handler :mouse_left_push, -> target do
      model.on_forward_message unless view.select_visible?
    end
  end

  def open_select_view(args)
    view, model = self.view, self.model
    view.open_select_view(args) do |target|
      view.close_select_view
      model.on_select(target.id)
    end
  end

  def setup_status(args)
    view.setup_status(args)
  end

  def update_status(args)
    view.update_status(args)
  end

  def open_message_view
    view.open_message_view
  end

  def open_status_view
    view.open_status_view
  end

  def close_status_view
    view.close_status_view
  end

  def message_visible?
    view.message_visible?
  end

  def add_message(arg)
    view.add_message(arg)
  end

  def clear_message
    view.clear_message
  end

  def hide_message
    view.hide_message
  end

  def newline
    view.add_message("\n")
  end

  def wait
    model.wait
  end

end
