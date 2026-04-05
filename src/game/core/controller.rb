module Controller

  module MouseUI

    def build_dispatcher(ui)
      SpriteUI::MouseEventDispatcher.new(ui)
    end

  end

  class Base

    attr_reader :model, :view, :event_dispatcher

    def initialize(model, view)
      @model = model
      @view = view
      @event_dispatcher = build_dispatcher(view.view)
    end

    def draw
      view.draw
    end

    def update
      event_dispatcher.update
      event_dispatcher.dispatch
    end

  end

end
