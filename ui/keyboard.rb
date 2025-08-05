module UI
  module Keyboard
    def self.drinkers_menu
      Telegram::Bot::Types::InlineKeyboardMarkup.new(inline_keyboard: [
        [
          Telegram::Bot::Types::InlineKeyboardButton.new(text: 'Добавить пьющего', callback_data: 'add_drink_man'),
          Telegram::Bot::Types::InlineKeyboardButton.new(text: 'Удалить пьющего', callback_data: 'delete_drink_man')
        ],
        [
          Telegram::Bot::Types::InlineKeyboardButton.new(text: 'Править пьющего', callback_data: 'edit_drink_man')
        ]
      ])
    end

    def self.cancel_button
      Telegram::Bot::Types::InlineKeyboardMarkup.new(inline_keyboard: [
        [Telegram::Bot::Types::InlineKeyboardButton.new(text: 'Отмена', callback_data: 'cancel')]
      ])
    end
  end
end
