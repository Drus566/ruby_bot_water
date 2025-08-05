require_relative '../ui/keyboard'
require_relative '../helpers/utils'

module Handlers
  class MessageHandler
    include UI
    include Helpers

    def initialize(bot, db, user_states)
      @bot = bot
      @db = db
      @user_states = user_states
    end

    def call(message)
      user_id = message.from.id

      # Если пользователь в состоянии диалога, обрабатываем его ввод
      if @user_states[user_id]
        handle_dialog_step(user_id, message.text)
        return
      end

      case message.text
      when '/drinkers'
        control_drinkers(message)
      when '/list'
        list_drinkers(message)
      else
        @bot.api.send_message(chat_id: user_id, text: "Неизвестная команда.")
      end
    end

    private

    def control_drinkers(message)
      @bot.api.send_message(chat_id: message.chat.id, text: 'Выберите действие:', reply_markup: UI::Keyboard.drinkers_menu)
    end

    def list_drinkers(message)
      drinkers = @db.list_drinkers
      if drinkers.empty?
        @bot.api.send_message(chat_id: message.chat.id, text: 'Список пуст.')
      else
        text = drinkers.map { |r| "#{r[0]}: #{r[1]} #{r[2]} #{r[3]}" }.join("\n")
        @bot.api.send_message(chat_id: message.chat.id, text: "Пьющие:\n#{text}")
      end
    end

    def handle_dialog_step(user_id, text)
      state = @user_states[user_id]

      case state[:action]
      when :add_user
        case state[:step]
        when :awaiting_first_name
          state[:data][:first_name] = text
          state[:step] = :awaiting_patronymic
          @bot.api.send_message(chat_id: user_id, text: 'Введите отчество:', reply_markup: UI::Keyboard.cancel_button)
        when :awaiting_last_name
          state[:data][:last_name] = text
          state[:step] = :awaiting_first_name
          @bot.api.send_message(chat_id: user_id, text: 'Введите имя:', reply_markup: UI::Keyboard.cancel_button)
        when :awaiting_patronymic
          state[:data][:patronymic] = text
  
          # Сохраняем пользователя
          data = state[:data]
          @db.add_drinker(data[:first_name], data[:last_name], data[:patronymic])
          @bot.api.send_message(chat_id: user_id, text: "Добавлен пьющий: #{data[:first_name]} #{data[:last_name]} #{data[:patronymic]}")
          @user_states.delete(user_id)
        end
      when :delete_user
        if Helpers::Utils.positive_number?(text)
          state[:data] = text
        end
      end
    end
  end
end
