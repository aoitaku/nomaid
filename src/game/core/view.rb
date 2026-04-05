module View

  class Base

    attr_accessor :screen
    attr_reader :view

    def initialize
      @screen = RenderTarget.new(Window.width, Window.height)
      @view = SpriteUI.build {
        layout :vertical_box
        width :full
        height :full
      }
      @view.target = screen
      init
    end

    def init
    end

    def add_event_handler(event, handler)
      view.add_event_handler(event, handler)
    end

    def add_ui(name, ui)
      ui.id = name
      ui.target = screen
      ui.all_components.each {|component| component.target = screen }
      view.add(ui)
      view.layout
    end

    def remove_child_from(name, target)
      view.find(target).components.delete_if {|component| component.id == name }
    end

    def draw
      view.draw
      Window.draw(0, 0, screen)
    end

  end

end
