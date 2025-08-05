require_relative '../ui/keyboard'
require_relative '../helpers/utils'

module Handlers
  class CallbackHandler
    include UI
    include Helpers

    def initialize(bot, db, user_states)
      @bot = bot
      @db = db
      @user_states = user_states
    end

    def call(callback_query)
      user_id = callback_query.from.id

      case callback_query.data
      when 'cancel'
        @user_states.delete(user_id)
        @bot.api.answer_callback_query(callback_query_id: callback_query.id, text: 'Добавление пользователя отменено')
      when 'add_drink_man'
        @user_states[user_id] = { action: :add_user, step: :awaiting_last_name, data: {} }
        @bot.api.answer_callback_query(callback_query_id: callback_query.id, text: 'Создание пользователя')
        @bot.api.send_message(chat_id: user_id, text: 'Введите фамилию:', reply_markup: UI::Keyboard.cancel_button)
      when 'delete_drink_man'
        @bot.api.answer_callback_query(callback_query_id: callback_query.id, text: 'Начинаем удаление (функция в разработке).')
        drinkers = @db.list_drinkers
        if drinkers.empty?
          @bot.api.send_message(chat_id: message.chat.id, text: 'Список пуст.')
        else
          @user_states[user_id] = { action: :delete_user, data: {} }
          text = drinkers.map { |r| "#{r[0]}: #{r[1]} #{r[2]} #{r[3]}" }.join("\n")
          @bot.api.send_message(chat_id: message.chat.id, text: "Введите номер пьющего для удаления\n#{text}")
        end
      when 'edit_drink_man'
        @bot.api.answer_callback_query(callback_query_id: callback_query.id, text: 'Функция редактирования в разработке.')
      else
        @bot.api.answer_callback_query(callback_query_id: callback_query.id, text: 'Неизвестная команда')
      end
    end
  end
end
