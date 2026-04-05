require_relative "core/view"

class GameView < View::Base

  def init
    message = SpriteUI::build {
      TextLabel(:message_box) {
        layout :flow
        text_align :space_between
        width :full
        height :full
        padding [8, 16]
        line_height 1.5
      }
      layout :horizontal_box
      width :full
      height 0.75
    }
    message.style_set(:visible, false)
    add_ui(:message, message)
    status = SpriteUI::build {
      layout :horizontal_box
      width :full
      height 0.25
      justify_content :center
    }
    status.style_set(:visible, false)
    add_ui(:status, status)
    select = SpriteUI::build {
      position :absolute
      layout :vertical_box
      width :full
      height :full
      align_items :center
      justify_content :center
    }
    select.style_set(:visible, false)
    add_ui(:select, select)
  end

  def open_select_view(**args, &callback)
    select_box = SpriteUI::build {
      args.each {|key, text|
        TextButton(key) {
          text text
          line_height 1.5
          onclick callback
        }
      }
      layout :vertical_box
      padding [8, 16]
      border_width 1
      border_color [255,255,255]
    }
    select_box.id = :select_box
    select_view.add(select_box)
    show_select
    select_view.layout
  end

  def close_select_view
    remove_child_from(:select_box, :select)
    hide_select
  end

  def open_message_view
    clear_message
    show_message
  end

  def add_message(message)
    message_box.text = message
    message_view.layout
  end

  def clear_message
    message_box.text = nil
    message_view.layout
  end

  def open_status_view
    view.layout
    show_status
  end

  def close_status_view
    hide_status
  end

  def setup_status(args)
    status_box = SpriteUI::build {
      args.each_slice(4) {|stats|
        ContainerBox {
          stats.each {|key, (text, value)|
            ContainerBox(key) {
              TextLabel(:label) {
                text text
                line_height 1.5
                width 0.3
                padding [8, 4, 8, 16]
              }
              TextLabel(:value) {
                text value
                text_align :right
                line_height 1.5
                width 0.5
                padding [8, 4]
              }
              TextLabel(:fluctuation) {
                text ''
                line_height 1.5
                width 0.2
                padding [8, 16, 8, 4]
              }
              layout :horizontal_box
              width 0.25
            }
          }
          width :full
          layout :horizontal_box
        }
      }
      width :full
      height :full
      layout :vertical_box
      border_width 1
      border_color [255,255,255]
    }
    status_box.id = :status_box
    status_view.add(status_box)
    view.layout
  end

  def update_status(args)
    args.each do |key, value|
      status = view.find(key)
      case value
      when Fixnum
        status.find(:value).text = value
        status.find(:fluctuation).text = ''
      when Array
        value, fluctuate = *value
        status.find(:value).text = value
        fluct_label = status.find(:fluctuation)
        if fluctuate < 0
          fluct_label.text = fluctuate.to_s
          fluct_label.color = [255,128,64]
        else
          fluct_label.text = "+#{fluctuate}"
          fluct_label.color = [64,255,128]
        end
      end
    end
    view.layout
  end

  def show_select
    select_view.style_set(:visible, true)
  end

  def hide_select
    select_view.style_set(:visible, false)
  end

  def show_message
    message_view.style_set(:visible, true)
  end

  def hide_message
    message_view.style_set(:visible, false)
  end

  def show_status
    status_view.style_set(:visible, true)
  end

  def hide_status
    status_view.style_set(:visible, false)
  end

  def message_visible?
    message_view.visible?
  end

  def select_visible?
    select_view.visible?
  end

  def select_view
    view.find(:select)
  end

  def status_view
    view.find(:status)
  end

  def message_view
    view.find(:message)
  end

  def message_box
    view.find(:message_box)
  end

end
