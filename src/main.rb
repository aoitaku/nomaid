%w[
  dxruby_sprite_ui
  quincite
  unicode-line_break
].each do |dir|
  $LOAD_PATH.push("#{APP_DIR}/lib/%s/lib" % dir)
end
require "dxruby"
require "dxruby_sprite_ui"
SpriteUI.equip :MouseEventHandler
Font.default = Font.new(20)

require_relative "game"

model = GameModel.new
view = GameView.new
controller = GameController.new(model, view)
game = Game.new(controller, "#{APP_DIR}/scripts/boot.rb")
game.run
